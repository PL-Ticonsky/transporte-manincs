# Guion de sustentación

Integrante: Josué Urrego López. Demostración de 7 minutos y preguntas de 8 minutos.

1. **0:00–0:45** Explicar problema, actores y modelo. Mostrar README y ER actual.
2. **0:45–2:00** Acceder como gerente y registrar solicitud desde Operaciones (RF-01). Como analista crear cotización (RF-02); mostrar solicitud cotizada, total calculado y auditoría.
3. **2:00–3:15** Aceptar la cotización desde el CRUD del analista. Como gerente confirmar desde Operaciones (RF-03). Mostrar pago realizado y cotización pagada.
4. **3:15–4:30** En el entorno temporal de ensayo, usar la cotización con CHECK de fallo intermedio. La interfaz devuelve 409; mostrar SELECT antes/después en DBeaver/pgAdmin: no quedó pago, la cotización sigue aceptada y no hay auditoría parcial.
5. **4:30–5:15** Repetir confirmación ya pagada y mostrar mensaje de RAISE EXCEPTION. Mostrar evidencia BEFORE con analista inactivo y AFTER con actor real.
6. **5:15–6:15** Mostrar reportes de rutas/subconsulta y disponibilidad/VIEW. Enseñar los índices comentados y una prueba concurrente.
7. **6:15–7:00** Mostrar aislamiento de propietario/conductor, pruebas y archivos reproducibles.

## Preparar la demostración

Ejecutar `python3 API/tests/demostracion.py`. Crea un clúster y API temporales, instala los scripts y prepara dos cotizaciones aceptadas: una para éxito y otra cuyo segundo cambio fallará. Imprime URL, IDs y conexión de DBeaver; detener con Ctrl+C elimina los procesos temporales. La base transporte no se usa.

## Preguntas que deben poder explicarse

- Diferencia entre PROCEDURE/CALL, FUNCTION/SELECT y trigger automático.
- Por qué Java delimita la transacción aunque llame procedimientos.
- Qué fila bloquea RF-03, por qué UNIQUE no basta para todos los cambios y cuándo ocurre rollback.
- Qué hacen SERIALIZABLE, SQLSTATE 40001/40P01 e Idempotency-Key.
- Diferencia entre GRANT, RLS, sesión original y rol definer.
- Cómo el AFTER inserta auditoría sin dar escritura directa al usuario.
- Qué columnas cubren los índices y qué consulta usa cada uno.
- Por qué el error del trigger BEFORE atraviesa HTTP y llega a la interfaz.

La sustentación debe usar datos temporales. No aplicar los CHECK de fallo ni el instalador a una base de trabajo.
