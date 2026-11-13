# Transporte Manints API

Proyecto Spring Boot 4.1.1 con Java 17, Spring Web MVC, JDBC y PostgreSQL.
Mantiene `model`, `repository` y `controller` como capas principales, con subcarpetas por área.

## Configuración

La conexión usa estas variables de entorno:

| Variable | Valor local predeterminado |
|---|---|
| `TRANSPORTE_DB_URL` | `jdbc:postgresql://localhost:5432/transportemanintz` |
| `TRANSPORTE_DB_USER` | `postgres` |
| `TRANSPORTE_DB_PASSWORD` | vacío |
| `PORT` | `8080` |

El nombre `transportemanintz` es un valor inicial tomado del encabezado del DDL; ajusta `TRANSPORTE_DB_URL` al nombre real de tu base. No guardes la contraseña en el repositorio.

## Estado

- Los modelos representan las 53 tablas del DDL.
- Los repositorios ya reciben `JdbcTemplate`, pero todavía no contienen consultas SQL.
- Los controladores son estructuras vacías; no hay endpoints.
- `src/main/resources/static/index.html` aún está vacío.
- Los scripts SQL existentes están fuera de esta carpeta; no se ejecutan automáticamente al iniciar la API.

Puedes compilar con `mvn test` y ejecutar con `mvn spring-boot:run` cuando tengas Maven y la conexión configurada.

## Frontend inicial

El frontend vive en `frontend/` y usa React, TypeScript y Vite. Por ahora contiene solamente la pantalla visual de inicio de sesión con cédula y contraseña; no envía datos ni autentica usuarios.

Para verlo durante el desarrollo:

```bash
cd frontend
npm install
npm run dev
```

Vite mostrará la dirección local, normalmente `http://localhost:5173/`. La página HTML vacía del backend en `src/main/resources/static/index.html` no representa todavía este frontend.
