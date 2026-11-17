# Transporte Manints API

API Spring Boot 4.1.1 con Java 17, Spring Web MVC, JdbcTemplate y PostgreSQL.
Las clases se agrupan por área dentro de `model`, `repository` y `controller`.

## Conexión

| Variable | Valor local predeterminado |
|---|---|
| `TRANSPORTE_DB_URL` | `jdbc:postgresql://localhost:5432/transportemanints?currentSchema=transporte` |
| `TRANSPORTE_DB_USER` | `postgres` |
| `TRANSPORTE_DB_PASSWORD` | vacío |
| `PORT` | `8080` |

Establece la contraseña mediante la variable de entorno. La base local existente usa el esquema `transporte`. Los scripts originales en `sql/` crean tablas en el esquema predeterminado (`public`), por lo que, al probarlos en una base nueva, usa una URL con `?currentSchema=public`. No ejecutes los scripts de creación sobre la base local existente.

## Funcionalidad implementada para los talleres S2 y S3

- `GET /solicitudes`, `GET /solicitudes/{id}`, `POST /solicitudes`, `PUT /solicitudes/{id}` y `DELETE /solicitudes/{id}`.
- `GET /tipos-carga` y `POST /tipos-carga`.
- `POST /solicitudes/con-cotizacion`: registra solicitud y cotización en una transacción. Las validaciones de entrada responden 400 y las restricciones de base de datos responden 409.
- `/` sirve una página sencilla que lista solicitudes y envía el formulario de alta conjunta.

Los demás modelos, repositorios y controladores siguen siendo la estructura inicial del proyecto; sus operaciones todavía no están implementadas.

## Ejecutar

Configura las variables anteriores y ejecuta `mvn spring-boot:run` desde esta carpeta. El frontend React en `frontend/` conserva su pantalla de inicio de sesión de muestra; no autentica usuarios y se ejecuta por separado con `npm install` y `npm run dev`.

El DDL y la población sintética del proyecto están en `sql/`. La documentación del diseño, los endpoints y las pruebas está en `Documentacion Transporte Manints/API REST/` dentro del vault de Obsidian.
