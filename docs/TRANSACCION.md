# RF-03: confirmar pago

Caso principal conservado de la entrega 2. `POST /operaciones/confirmar-pago` recibe `{"idCotizacion": 21}` y opcionalmente `nitProveedor`. No acepta una cédula de actor: usa la conexión PostgreSQL autenticada.

## Una sola transacción

Controller → TransporteService.confirmarPago → TransaccionConReintento → OperacionTransaccional (@Transactional SERIALIZABLE) → ProcedimientosRepository → CALL sp_confirmar_pago. La clave de idempotencia, el pago, el estado de la cotización y el AFTER de auditoría quedan en la misma conexión y transacción.

1. Reservar `(session_user, Idempotency-Key)`; una repetición con el mismo cuerpo devuelve el resultado guardado.
2. Comprobar usuario activo y rol gerente/admin; bloquear cotización mediante `FOR UPDATE OF c`.
3. Comprobar que pertenece a la bodega del gerente, o que el actor es admin; rechazar cotizaciones ajenas como 404.
4. Exigir estado aceptada y proveedor correcto/activo. `FOR SHARE` protege la fila del proveedor durante la confirmación.
5. Bloquear el pago existente con `FOR UPDATE`, o insertarlo si aún no existe. UNIQUE(id_cotizacion) protege la rama de INSERT.
6. Guardar pago realizado y fecha; cambiar cotización a pagada. El trigger AFTER inserta su auditoría.
7. Guardar resultado idempotente y confirmar al salir del servicio. Cualquier excepción revierte todo.

No hay COMMIT ni ROLLBACK dentro de los procedimientos. Los reintentos comienzan otra transacción y solo se aplican a serialización/deadlock, máximo tres intentos. Una confirmación repetida con otra clave devuelve 400; con la misma clave devuelve el primer resultado sin duplicar el pago.

## Concurrencia y bloqueos

El caso principal bloquea cotización → proveedor → pago. Para la misma cotización dos confirmaciones no observan un estado aceptada sin coordinarse: la segunda espera o reintenta tras 40001 y luego ve pagada. La prueba concurrente exige exactamente una respuesta 200 y otra 400 y un único pago. Los CRUD de actualización/eliminación bloquean la fila objetivo; otras reglas de asignación se protegen mediante SERIALIZABLE y la vista de disponibilidad.

## Rollback reproducible

`API/tests/requisitos.py` crea una cotización aceptada en el clúster temporal y agrega un CHECK de prueba que prohíbe cambiar **esa cotización** a pagada. El procedimiento alcanza la escritura del pago y falla al actualizar la cotización. La respuesta es 409. SELECT antes/después debe mostrar cotización aceptada, cero pagos nuevos, mismo historial de auditoría y ninguna reserva idempotente residual.

La evidencia real está en [evidencias/rollback-pago.json](evidencias/rollback-pago.json). Las capturas de interfaz muestran éxito, mensaje de negocio y fallo intermedio. El CHECK de prueba no está en ningún SQL de instalación ni hay una puerta de fallo en producción.

```sql
SELECT id_cotizacion,estado_cotizacion FROM public.cotizacion_solicitud WHERE id_cotizacion = :id;
SELECT * FROM public.pago_proveedor WHERE id_cotizacion = :id;
SELECT * FROM public.audit_cotizacion_solicitud WHERE id_registro = :id_texto;
```

## Seguridad

`transporte_operador` no puede iniciar sesión, recibir miembros ni saltar RLS. Solo las rutinas revisadas son SECURITY DEFINER; comprueban session_user y pertenencia a la bodega antes de escribir. Sus objetos están calificados con public y el search_path comienza por pg_catalog. PUBLIC no tiene EXECUTE. La auditoría usa el rol independiente `transporte_auditor` y registra session_user, nunca el rol técnico. Las membresías y flags de los roles técnicos se verifican durante la instalación.
