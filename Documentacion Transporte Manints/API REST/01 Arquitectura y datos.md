# Arquitectura y datos

## Capas

El backend usa Java 17, Spring Boot 4.1.1, Spring Web MVC, Spring JDBC y PostgreSQL. `TransporteManintsApplication` inicia la aplicación. La estructura solicitada sigue `model/`, `repository/` y `controller/`; cada capa contiene las mismas áreas: `identidad`, `territorio`, `flota`, `comercial`, `operacion` y `finanzas`. `auditoria/` se subdivide en `auditoria_identidad`, `auditoria_territorio`, `auditoria_flota`, `auditoria_comercial`, `auditoria_operacion` y `auditoria_finanzas`. Los modelos fueron creados desde el DDL del proyecto. La mayoría de repositorios y controladores sigue como estructura inicial; las consultas reales del taller se concentran en `comercial`.

`SolicitudController` recibe HTTP. `SolicitudRepository` usa `JdbcTemplate` y `NamedParameterJdbcTemplate`, convierte filas a `Solicitud` y usa `GeneratedKeyHolder` para devolver la llave creada. `SolicitudCotizacionService` coordina la operación de dos tablas y lleva `@Transactional`. `CotizacionSolicitudRepository` inserta la cotización; `TipoCargaRepository` permite consultar y crear tipos de carga. `ManejadorErrores` convierte reglas de entrada en 400 y violaciones de integridad en 409.

## Base de datos

La base local se llama `transportemanints` y sus tablas de trabajo están en el esquema `transporte`. La URL predeterminada de la API es `jdbc:postgresql://localhost:5432/transportemanints?currentSchema=transporte`. Usuario, contraseña, URL y puerto se configuran mediante `TRANSPORTE_DB_USER`, `TRANSPORTE_DB_PASSWORD`, `TRANSPORTE_DB_URL` y `PORT`. La contraseña no se guarda en el repositorio.

La fuente del proyecto está en `SQL/DDL/2. DDL.sql` y `SQL/DML/2. Poblacion sintetica.sql`; se copiaron al repositorio como `sql/01_ddl_transporte.sql` y `sql/02_poblacion_sintetica.sql`. El DDL fuente contiene 53 tablas y crea en el esquema predeterminado; la base local existente tiene 51 tablas en `transporte` y algunas restricciones adicionales. Los scripts del repositorio son una copia de la fuente, no una migración para ejecutar sobre la base local. Para probarlos se debe usar una base nueva y `?currentSchema=public`.

En el caso de uso intervienen `solicitud` y `cotizacion_solicitud`. La primera referencia `bodega`, `municipio` y `tipo_carga`; la segunda referencia la solicitud y `analista`. PostgreSQL valida estas relaciones. `tipo_carga.codigo_carga` tiene una restricción UNIQUE. La base local también contiene restricciones CHECK que no están todas en la copia del DDL.

## Frontend

`frontend/` es un proyecto React, TypeScript y Vite con una pantalla visual de inicio de sesión por cédula y contraseña. Todavía no autentica ni llama a la API. La página `src/main/resources/static/index.html` es una interfaz sencilla para el taller S3: lista solicitudes con GET y registra solicitud más cotización con POST. Spring Boot sirve esta página en `/` al iniciar la API. Son dos interfaces distintas dentro del mismo repositorio.
