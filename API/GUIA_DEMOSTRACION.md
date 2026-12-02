# Guía rápida de pruebas — Transporte Manints

## 1. Abrir el aplicativo

**Desde IntelliJ:** abrir el proyecto Maven `API/pom.xml`, seleccionar JDK 21 y ejecutar `TransporteManintsApplication.main()`.

Si el servicio anterior ocupa el puerto, abrir una terminal y ejecutar:

```bash
systemctl --user stop transporte-manints
```

Abrir **http://127.0.0.1:8080/**. Esta dirección usa **transporte**, esquema `public`, puerto PostgreSQL `5432`. Las operaciones exitosas sí guardan datos allí.

**Alternativa sin IntelliJ:**

```bash
systemctl --user start transporte-manints
```

Usar una sola forma de arranque a la vez. Detener IntelliJ con el botón rojo antes de iniciar el servicio.

**Código del arranque:** [API/src/main/java/com/transportemanints/TransporteManintsApplication.java](src/main/java/com/transportemanints/TransporteManintsApplication.java). La conexión está en [API/src/main/resources/application.properties](src/main/resources/application.properties).

## 2. Abrir el entorno temporal para ensayar

Abrir otra terminal y ejecutar:

```bash
cd "/home/ticonksy/Documents/Obsidian Vault/Transporte Manints"
python3 API/tests/demostracion.py
```

Esperar a que aparezca **DEMO DISPONIBLE**. Antes se ejecutan las comprobaciones automáticas; deben indicar `FALLOS 0`.

Abrir **http://127.0.0.1:18094/**. Dejar la terminal abierta.

| Dirección | Base | Para qué usarla |
|---|---|---|
| `http://127.0.0.1:8080/` | `transporte`, puerto 5432 | Aplicativo con los datos existentes. |
| `http://127.0.0.1:18094/` | `backend_prueba`, puerto 55450 | Ensayar y demostrar el fallo intermedio sin afectar transporte. |

**Se recomienda hacer toda esta demostración en 18094.** Los procedimientos, auditoría y permisos también se pueden comprobar en 8080, donde los registros creados se conservarán. La restricción artificial de rollback existe únicamente en el entorno temporal.

**Código del entorno:** [API/tests/demostracion.py](tests/demostracion.py) llama a [API/tests/integracion.py](tests/integracion.py), que crea PostgreSQL temporal, instala los SQL y levanta la API de demostración.

## 3. Usuarios

Todos usan contraseña **`123`**. Ingresar primero la cédula y después la contraseña.

| Rol | Cédula |
|---|---|
| Gerente | `1000000004` |
| Analista | `1000000002` |
| Administrador | `1000000003` |
| Conductor | `1000000005` |
| Propietario | `1000000010` |
| Sudo, consulta de auditorías | `1000000001` |

Cambiar de usuario con **Salir**. En la copia temporal el gerente 4 reúne también el rol analista por las pruebas de preparación; en transporte conserva su rol original.

**Código del acceso:** [API/src/main/java/com/transportemanints/config/AutenticacionPostgres.java](src/main/java/com/transportemanints/config/AutenticacionPostgres.java) valida las credenciales; [API/src/main/java/com/transportemanints/service/CatalogoService.java](src/main/java/com/transportemanints/service/CatalogoService.java) consulta las capacidades de cada usuario.

## 4. Procedimiento de registrar solicitud y trigger de normalización

1. Ingresar como **gerente**.
2. Abrir **Operaciones → Registrar solicitud**.
3. Completar:

| Campo | Valor |
|---|---|
| Bodega de origen | `1` |
| Municipio de destino | `5` |
| Tipo de carga | `1` |
| Peso de la carga | `100` |
| Descripción | `  DEMO   SUSTENTACIÓN  ` |
| Fechas opcionales | Dejar vacías |

4. Pulsar **Registrar solicitud** y anotar el número generado como **SOLICITUD**.
5. Debe mostrar la operación completada y estado **pendiente**.
6. En la bandeja **Solicitudes**, la descripción debe quedar **`demo sustentacion`**: el trigger BEFORE quitó tildes, espacios sobrantes y mayúsculas.

**Prueba de error:** cambiar el peso a `-100` y ejecutar. Debe mostrar **“El peso debe ser mayor que cero”**, sin crear otra solicitud.

**Al terminar esta prueba, mostrar este código:**

- **Procedimiento SQL:** [SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql — línea 401](../SQL/FUNCIONES%20ALMACENADAS/3.%20Procedimientos%20de%20negocio.sql#L401) → `sp_registrar_solicitud`: validaciones e INSERT de la solicitud.
- **Endpoint:** [API/src/main/java/com/transportemanints/controller/OperacionesController.java — línea 16](src/main/java/com/transportemanints/controller/OperacionesController.java#L16) → `solicitud()`.
- **Servicio:** [API/src/main/java/com/transportemanints/service/TransporteService.java — línea 72](src/main/java/com/transportemanints/service/TransporteService.java#L72) → `registrarSolicitud()`.
- **Llamada a PostgreSQL:** [API/src/main/java/com/transportemanints/repository/ProcedimientosRepository.java — línea 13](src/main/java/com/transportemanints/repository/ProcedimientosRepository.java#L13) → `solicitud()`, contiene el `CALL`.
- **Trigger de normalización:** [SQL/TRIGGERS (TIGRES)/NORMALIZACION/1. Normalizacion.sql — línea 125](../SQL/TRIGGERS%20%28TIGRES%29/NORMALIZACION/1.%20Normalizacion.sql#L125) → `fn_norm_solicitud()`; el trigger `trg_norm_solicitud` se declara en la línea 135.

## 5. Procedimiento de crear cotización

1. Salir e ingresar como **analista**.
2. Abrir **Operaciones → Crear cotización**.
3. Ingresar:

| Campo | Valor |
|---|---|
| N.º solicitud | **SOLICITUD**, obtenida antes |
| Tarifa por kg y km | `2` |
| Distancia estimada | `10` |
| Duración estimada | `1` |

4. Ejecutar y anotar el número como **COTIZACIÓN**.
5. Debe devolver total **2000** (`2 × 100 × 10`). La solicitud cambia a **cotizada**.
6. Para probar un rechazo, cambiar la tarifa a `3` e intentar cotizar esa misma solicitud: debe indicar que **la solicitud no está pendiente**.

**Al terminar esta prueba, mostrar este código:**

- **Procedimiento SQL:** [SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql — línea 601](../SQL/FUNCIONES%20ALMACENADAS/3.%20Procedimientos%20de%20negocio.sql#L601) → `sp_crear_cotizacion`: bloqueo de solicitud, cálculo, INSERT y cambio de estado.
- **Endpoint:** [API/src/main/java/com/transportemanints/controller/OperacionesController.java — línea 19](src/main/java/com/transportemanints/controller/OperacionesController.java#L19) → `cotizacion()`.
- **Servicio:** [API/src/main/java/com/transportemanints/service/TransporteService.java — línea 79](src/main/java/com/transportemanints/service/TransporteService.java#L79) → `crearCotizacion()`.
- **Llamada a PostgreSQL:** [API/src/main/java/com/transportemanints/repository/ProcedimientosRepository.java — línea 16](src/main/java/com/transportemanints/repository/ProcedimientosRepository.java#L16) → `cotizacion()`, contiene el `CALL`.

## 6. Procedimiento de confirmar pago y transacción exitosa

1. Con el **analista**, abrir **Mi trabajo → Cotizaciones**.
2. Buscar **COTIZACIÓN**, pulsar **Abrir / editar**, cambiar **Estado** a `aceptada` y guardar.
3. Salir e ingresar como **gerente**.
4. Abrir **Operaciones → Confirmar pago**.
5. Poner **COTIZACIÓN**; dejar el NIT opcional vacío.
6. Pulsar **Confirmar pago**.

**Resultado:** “Pago confirmado. La cotización quedó pagada”. En las bandejas, el pago debe estar **realizado** y la cotización **pagada**. Ambos cambios pertenecen a la misma transacción.

**Duplicados:** pulsar otra vez sin cambiar el formulario debe devolver el mismo pago por idempotencia. Para probar el rechazo de un nuevo intento, seleccionar otra operación y volver a Confirmar pago; ingresar la misma cotización. Debe indicar que no está aceptada o ya fue pagada.

**Al terminar esta prueba, mostrar este código:**

- **Procedimiento SQL:** [SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql — línea 845](../SQL/FUNCIONES%20ALMACENADAS/3.%20Procedimientos%20de%20negocio.sql#L845) → `sp_confirmar_pago`: bloqueos, escritura del pago y cambio de cotización a pagada.
- **Endpoint:** [API/src/main/java/com/transportemanints/controller/OperacionesController.java — línea 22](src/main/java/com/transportemanints/controller/OperacionesController.java#L22) → `pago()`.
- **Servicio:** [API/src/main/java/com/transportemanints/service/TransporteService.java — línea 87](src/main/java/com/transportemanints/service/TransporteService.java#L87) → `confirmarPago()`.
- **Llamada a PostgreSQL:** [API/src/main/java/com/transportemanints/repository/ProcedimientosRepository.java — línea 19](src/main/java/com/transportemanints/repository/ProcedimientosRepository.java#L19) → `pago()`, contiene el `CALL`.
- **Transacción:** [API/src/main/java/com/transportemanints/service/OperacionTransaccional.java — línea 8](src/main/java/com/transportemanints/service/OperacionTransaccional.java#L8) → aquí está `@Transactional`.
- **Idempotencia:** [API/src/main/java/com/transportemanints/service/TransporteService.java — línea 103](src/main/java/com/transportemanints/service/TransporteService.java#L103) → `unaVez()` evita repetir el alta con la misma clave.

## 7. Trigger AFTER de auditoría

1. Ingresar como **Sudo**.
2. En el menú lateral buscar **Auditoría**, correspondiente a **cotizacion_solicitud**.
3. Buscar el número **COTIZACIÓN** en el campo Registro.
4. Deben aparecer la creación y las actualizaciones, con operación, fecha, cédula responsable y datos anteriores/nuevos.

La auditoría se creó automáticamente: el usuario no la registró manualmente. En el historial deben figurar el analista y el gerente en sus operaciones correspondientes.

**Código del AFTER:** [SQL/TRIGGERS (TIGRES)/AUDITORIA/1. Auditoria.sql — línea 427](../SQL/TRIGGERS%20%28TIGRES%29/AUDITORIA/1.%20Auditoria.sql#L427) → `fn_audit_cotizacion_solicitud()` inserta el historial. El trigger `trg_audit_cotizacion_solicitud` está en la línea 449 del mismo archivo.

## 8. Rollback por fallo intermedio — solo en 18094

La terminal de la demostración imprime dos números: **cotización de éxito** y **cotización de fallo intermedio**. Usar esos números; pueden cambiar entre ejecuciones.

1. Entrar al aplicativo **18094** como gerente.
2. Ir a **Operaciones → Confirmar pago**.
3. Introducir el número de **fallo intermedio** y confirmar.
4. Debe mostrar un error de integridad, HTTP **409**. El pago se intentó guardar, pero el cambio posterior de cotización falló y todo se revirtió.

**Cómo comprobar que no quedó el pago:** abrir otra terminal y copiar el comando `psql ...` que imprime la demostración en la línea **Consultas de evidencia**. Ese comando conecta a la copia temporal por su carpeta local, sin pedir la contraseña administrativa de transporte.

Dentro de esa consola pegar:

```sql
\prompt 'Numero de cotizacion de fallo intermedio: ' cot_fallo

SELECT c.id_cotizacion, c.estado_cotizacion,
       p.id_pago_proveedor, p.estado_pago
FROM public.cotizacion_solicitud c
LEFT JOIN public.pago_proveedor p USING (id_cotizacion)
WHERE c.id_cotizacion = :cot_fallo;
```

Ejecutar la consulta antes y después del intento en pantalla. En ambos casos debe quedar **aceptada**, sin identificador de pago. Repetir el intento en pantalla debe seguir sin dejar pagos.

Después probar en pantalla la **cotización de éxito** que imprimió la terminal: esa sí debe confirmarse.

**Código del rollback que debes mostrar:**

- [API/src/main/java/com/transportemanints/service/OperacionTransaccional.java — línea 8](src/main/java/com/transportemanints/service/OperacionTransaccional.java#L8) → `@Transactional(rollbackFor=Exception.class, isolation=Isolation.SERIALIZABLE)`.
- [API/src/main/java/com/transportemanints/service/TransaccionConReintento.java — línea 13](src/main/java/com/transportemanints/service/TransaccionConReintento.java#L13) → `ejecutar()`, cada reintento inicia otra transacción.
- [SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql — línea 845](../SQL/FUNCIONES%20ALMACENADAS/3.%20Procedimientos%20de%20negocio.sql#L845) → `sp_confirmar_pago`, donde se escriben pago y cotización.
- [API/tests/requisitos.py](tests/requisitos.py) → buscar `prueba_rollback_navegador`: prepara el fallo solamente en la copia temporal.

## 9. Trigger BEFORE que rechaza analista inactivo

La interfaz no permite suplantar al analista ni iniciar sesión con una cuenta inactiva. Por eso esta prueba específica se comprueba desde la consola del **entorno temporal** o mediante la prueba HTTP automática.

En la consola `psql` del paso anterior, ejecutar:

```sql
BEGIN;

UPDATE public.usuario
SET activo = false
WHERE cedula = '1000000018';

INSERT INTO public.cotizacion_solicitud
    (id_solicitud, cedula_analista, tarifa_kg_km,
     peso_cotizado_kg, distancia_estimada_km, valor_total)
VALUES (1, '1000000018', 1, 100, 10, 1000);

ROLLBACK;
```

Debe rechazar la inserción con el mensaje de **analista inexistente o inactivo**. Si la herramienta se detiene en el error, ejecutar `ROLLBACK;` por separado para deshacer la desactivación de prueba. Los saltos de identificadores después de un rollback son normales.

La preparación automática del entorno también ejecuta este rechazo **a través de la API**. Buscar en su terminal la línea `BEFORE rechaza analista inactivo desde HTTP: 400`.

**Código del BEFORE de rechazo:** [SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql — línea 321](../SQL/FUNCIONES%20ALMACENADAS/3.%20Procedimientos%20de%20negocio.sql#L321) → `fn_validar_analista_activo()`. El trigger `trg_validar_analista_activo` está en la línea 377 del mismo archivo. La prueba HTTP se encuentra en [API/tests/requisitos.py](tests/requisitos.py); buscar `BEFORE rechaza analista inactivo desde HTTP`.

## 10. Permisos, funciones y reportes

- **Conductor 1000000005:** entrar a Mi perfil y usuarios. Debe ver su propia ficha; en Manifiestos debe ver sus viajes. No debe tener botones para crear manifiestos ni confirmar pagos.
- **Propietario 1000000010:** abrir Tractocamiones. Debe ver sus equipos, no todos. Al editar, la cédula del propietario debe estar protegida.
- **Analista:** Operaciones → Consultar rutas con segmentos → Consultar. Debe listar rutas y su cantidad de segmentos; demuestra la subconsulta.
- **Administrador:** Operaciones → Consultar disponibilidad → Consultar. Debe devolver la proyección autorizada; demuestra la vista con JOINs.

En DBeaver, conectado a transporte como administrador, estas consultas son de lectura:

```sql
SELECT * FROM public.fn_roles_usuario('1000000004');
-- Debe devolver gerente.

SELECT public.fn_normalizar_texto('  PRUEBA   ÁCIDO  ');
-- Debe devolver: prueba acido.

SELECT * FROM public.fn_rutas_mas_utilizadas(5);
-- Hasta cinco rutas, según los manifiestos existentes.
```

**Código de estas comprobaciones:**

- **Permisos de la interfaz:** [API/src/main/java/com/transportemanints/service/CatalogoService.java — línea 13](src/main/java/com/transportemanints/service/CatalogoService.java#L13) → `listar()`.
- **Políticas que filtran filas:** [SQL/SEGURIDAD Y ROLEZ/4. RLS.sql](../SQL/SEGURIDAD%20Y%20ROLEZ/4.%20RLS.sql).
- **Reportes y subconsulta:** [API/src/main/java/com/transportemanints/repository/ProcedimientosRepository.java — línea 39](src/main/java/com/transportemanints/repository/ProcedimientosRepository.java#L39) → `rutas()` y `disponibilidad()`.
- **Vista con JOINs:** [API/sql/03_soporte_backend.sql](sql/03_soporte_backend.sql) → `disponibilidad_manifiestos`.
- **Funciones de consulta:** [SQL/FUNCIONES ALMACENADAS/2. Implementacion de las funciones.sql](../SQL/FUNCIONES%20ALMACENADAS/2.%20Implementacion%20de%20las%20funciones.sql) → buscar `fn_roles_usuario` y `fn_rutas_mas_utilizadas`.
- **Función de normalización:** [SQL/TRIGGERS (TIGRES)/NORMALIZACION/1. Normalizacion.sql — línea 6](../SQL/TRIGGERS%20%28TIGRES%29/NORMALIZACION/1.%20Normalizacion.sql#L6) → `fn_normalizar_texto()`.

## 11. Dónde revisar el código

Raíz del proyecto: **`/home/ticonksy/Documents/Obsidian Vault/Transporte Manints`**. Las rutas siguientes son completas y se pueden abrir directamente.

| Qué revisar | Archivo y qué buscar |
|---|---|
| Clase para arrancar desde IntelliJ | [TransporteManintsApplication.java](src/main/java/com/transportemanints/TransporteManintsApplication.java) |
| Endpoints de los tres procedimientos | [OperacionesController.java](src/main/java/com/transportemanints/controller/OperacionesController.java) |
| Coordinación y reglas | [TransporteService.java](src/main/java/com/transportemanints/service/TransporteService.java): registrarSolicitud, crearCotizacion, confirmarPago, validarManifiesto y validarLiquidacion |
| CALL y consultas de reportes | [ProcedimientosRepository.java](src/main/java/com/transportemanints/repository/ProcedimientosRepository.java) |
| Límite de la transacción | [OperacionTransaccional.java](src/main/java/com/transportemanints/service/OperacionTransaccional.java): @Transactional, SERIALIZABLE y rollbackFor |
| Reintentos de concurrencia | [TransaccionConReintento.java](src/main/java/com/transportemanints/service/TransaccionConReintento.java) |
| Evitar POST duplicados | [IdempotenciaRepository.java](src/main/java/com/transportemanints/repository/IdempotenciaRepository.java) y unaVez en TransporteService |
| Procedimientos y BEFORE de rechazo | [3. Procedimientos de negocio.sql](../SQL/FUNCIONES%20ALMACENADAS/3.%20Procedimientos%20de%20negocio.sql): sp_registrar_solicitud, sp_crear_cotizacion, sp_confirmar_pago, fn_validar_analista_activo y trg_validar_analista_activo |
| BEFORE de normalización | [1. Normalizacion.sql](../SQL/TRIGGERS%20%28TIGRES%29/NORMALIZACION/1.%20Normalizacion.sql) |
| AFTER de auditoría | [1. Auditoria.sql](../SQL/TRIGGERS%20%28TIGRES%29/AUDITORIA/1.%20Auditoria.sql): fn_audit_cotizacion_solicitud y trg_audit_cotizacion_solicitud |
| Funciones de consulta | [2. Implementacion de las funciones.sql](../SQL/FUNCIONES%20ALMACENADAS/2.%20Implementacion%20de%20las%20funciones.sql) |
| Vista e idempotencia | [03_soporte_backend.sql](sql/03_soporte_backend.sql) |
| Índices comentados | [3. Indices de consulta.sql](../SQL/DDL/3.%20Indices%20de%20consulta.sql) |
| Formularios de pantalla | [app.js](src/main/resources/static/app.js): operationDefinitions y operation-form |
| Casos automáticos y fallo provocado | [requisitos.py](tests/requisitos.py) |
| Arranque de la demostración | [demostracion.py](tests/demostracion.py) |

**En DBeaver:** transporte → Esquemas → public → Procedimientos o Funciones. Para los triggers, abrir Tablas → cotizacion_solicitud → Triggers. Actualizar el árbol si no aparecen. Los procedimientos son objetos de PostgreSQL; los service son código Java.

## 12. Terminar y comprobaciones automáticas adicionales

- En la terminal del entorno temporal pulsar **Ctrl + C**: detiene su API y PostgreSQL temporal. No detiene la aplicación de IntelliJ ni transporte.
- Cerrar `psql` con `\q`.
- La terminal imprime **Evidencias de la prueba: /tmp/manints-integracion-...**. En esa carpeta están `resultados-http.json` y `evidencia-rollback-pago.json`.

Para repetir únicamente la suite automática, desde la raíz del proyecto:

```bash
python3 API/tests/integracion.py
```

También verifica concurrencia entre dos administradores, idempotencia, restricciones, manifiestos y liquidaciones. Debe terminar con **FALLOS 0**. Usa otra base temporal, no transporte.

Si Playwright y Chromium ya están preparados en el entorno Python de pruebas:

```bash
python3 API/tests/integracion.py --interfaz
```

Esta variante añade las pruebas automáticas del navegador. Postman queda para una etapa posterior.
