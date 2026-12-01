# Transporte Manints

Sistema de gestión de transporte de carga: conecta solicitudes, cotizaciones y pagos con la asignación de manifiestos y las liquidaciones de conductores y propietarios. Lo utilizan gerentes, analistas, administradores, conductores, propietarios, gestores de rutas y un perfil de consulta global.

**Integrante único:** Josué Urrego López, código 20222020131. Responsable de análisis, modelo, SQL, API, interfaz, pruebas y documentación. No se atribuyen contribuciones a otros integrantes.

## Funcionalidades implementadas

1. Autenticación por cédula y contraseña PostgreSQL, con dos pantallas y permisos por identidad.
2. Registro de solicitudes de transporte y consulta de las solicitudes de cada bodega.
3. Creación de cotizaciones con cálculo de tarifa × peso × distancia.
4. Confirmación de pago y cierre de cotización como una sola transacción (caso principal RF-03).
5. Asignación de manifiestos con pago, licencia, capacidad, refrigeración y ocupación validados.
6. Finalización de manifiestos y generación de liquidaciones de conductor y equipos.
7. Administración de vehículos y consulta de los equipos propios del propietario.
8. Administración de rutas y segmentos y consulta de su cantidad mediante subconsulta.
9. Consulta de disponibilidad mediante una vista con JOINs y control por identidad.
10. Consulta del historial de auditoría, con actor y cambios anteriores/nuevos.
11. Validación de vigencias salariales y protección de recursos asignados.
12. Altas idempotentes y reintentos limitados de concurrencia.

## Instalación y configuración

Requiere PostgreSQL con `unaccent`, JDK 17 o posterior y Maven. Java usa Spring Boot, Spring MVC y JdbcTemplate; no necesita iniciar el prototipo React de `API/frontend`.

1. Crear **una base vacía** con una cuenta de instalación PostgreSQL SUPERUSER. Ejemplo: `createdb -U postgres manints_pruebas`.
2. Desde la raíz del proyecto ejecutar `psql -X -U postgres -d manints_pruebas -v ON_ERROR_STOP=1 -f sql/00_instalar.sql`. Instala las 53 tablas del dominio/auditoría, una tabla técnica, datos sintéticos, roles, RLS, triggers, funciones, vista, procedimientos e índices. No ejecuta borrado ni restauración. Las entradas numeradas de `sql/` referencian los maestros originales de `SQL/` sin reorganizarlos.
3. Configurar `TRANSPORTE_DB_URL=jdbc:postgresql://127.0.0.1:5432/manints_pruebas?currentSchema=public`. La conexión de usuario se obtiene del inicio de sesión, no de una contraseña global de aplicación.
4. Desde `API/`, ejecutar `mvn spring-boot:run` y abrir `http://127.0.0.1:8080/`. `PORT` cambia el puerto y `TRANSPORTE_BIND` la dirección local. Para una publicación remota configurar HTTPS.
5. Usar las cuentas sintéticas de [la guía](API/GUIA_PRUEBAS.md). Contraseña sintética: `123`. El gestor 1000000018 está inactivo en los datos originales; su activación para demostraciones debe hacerse solo en la copia de pruebas.

**No ejecutar el instalador sobre `transporte` ni sobre otra base con datos que se quieran conservar.** Los scripts de limpieza son herramientas separadas y no forman parte del instalador.

## Documentación y diagrama ER

- [Documento final](docs/PROYECTO_FINAL.md) y [versión PDF de nueve páginas](docs/Proyecto_Final_Transporte_Manints.pdf).
- [Diagrama completo generado del catálogo PostgreSQL](docs/diagrama-er.svg), con PK, FK y cardinalidades. [Versión PDF ampliable](docs/diagrama-er.pdf).
- [Modelo y decisiones de cardinalidad](docs/MODELO.md).
- [Transacción y evidencia de rollback](docs/TRANSACCION.md).
- [Matriz de requisitos y archivos de evidencia](docs/REQUISITOS.md).
- [Guion de sustentación](docs/SUSTENTACION.md).

## Endpoints principales

Todas las rutas de datos requieren autenticación. El catálogo no concede permisos; PostgreSQL vuelve a comprobarlos.

| Método | URL | Descripción |
|---|---|---|
| GET | `/api/sesion` | Identidad y roles actuales |
| GET | `/api/catalogo` | Recursos y permisos efectivos |
| GET | `/api/operaciones` | Procedimientos y reportes autorizados |
| GET | `/solicitudes` | Solicitudes visibles, con límite y desplazamiento |
| POST | `/operaciones/solicitudes` | RF-01, llama a `sp_registrar_solicitud` |
| POST | `/operaciones/cotizaciones` | RF-02, llama a `sp_crear_cotizacion` |
| POST | `/operaciones/confirmar-pago` | RF-03 principal, llama a `sp_confirmar_pago` |
| POST | `/solicitudes/con-cotizacion` | Alta conjunta implementada en Java |
| GET | `/reportes/rutas` | Rutas y cantidad de segmentos, subconsulta correlacionada |
| GET | `/reportes/disponibilidad` | Consulta la vista con JOINs y filtro de identidad |
| POST | `/manifiestos` | Asignación de viaje validada |
| PUT | `/manifiestos/{id}` | Actualización y cierre de viaje |
| POST | `/liquidaciones-conductor` | Liquidación calculada por el servidor |
| GET | `/auditorias/cotizacion-solicitud` | Historial comercial autorizado |

Los 29 recursos operativos implementan GET de lista/detalle, POST, PUT y DELETE; las 24 auditorías solo GET de lista/detalle. Hay 202 combinaciones de método y ruta. Inventario de recursos en [API/README.md](API/README.md). Segmentos usa la clave compuesta `/segmentos-ruta/{id_ruta}/{orden_segmento}`.

POST de registro devuelve 201, confirmación de pago 200, PUT 200 y DELETE 204. Entrada o regla de negocio: 400; autenticación: 401; permisos: 403; no encontrado/no visible: 404; restricción o conflicto: 409. El mensaje de las excepciones controladas de negocio de los procedimientos llega a la interfaz. Los detalles internos de SQL no se publican.

## Procedimientos, triggers y transacciones

Los tres procedimientos de la entrega 2 están integrados y llamados desde endpoints. Registro de solicitud conserva SECURITY INVOKER; cotización y confirmación usan un rol técnico NOLOGIN con privilegios limitados, sin miembros, identidad `session_user`, comprobación de actor y `search_path` fijo. El gerente solo confirma pagos de su bodega; admin puede confirmar pagos operativos. Esto no da INSERT/UPDATE genérico de pagos a esos roles.

El BEFORE rechaza cotizaciones con analista inexistente o inactivo; el AFTER de auditoría escribe en otra tabla y conserva al actor original. Las reglas complejas de manifiestos y liquidaciones permanecen en Java. Todas las modificaciones usan `@Transactional` SERIALIZABLE, reintentos de 40001/40P01 e idempotencia de POST.

## Pruebas y reproducción

Desde `API/`: `mvn dependency:go-offline`, luego `python3 tests/integracion.py`. Se requieren `javac`, `initdb`, `pg_ctl`, `createdb` y `psql`; puertos temporales 55448 y 18092 libres. La suite compila fuera del repositorio, instala todos los scripts en un clúster temporal independiente y detiene los servicios al finalizar. Nunca abre `transporte`.

Para incluir interfaz, instalar Playwright en el entorno de pruebas, preparar Chromium y ejecutar `python3 tests/integracion.py --interfaz`. `PLAYWRIGHT_CHROMIUM_EXECUTABLE` permite usar un navegador instalado. Resultados seleccionados en [docs/evidencias](docs/evidencias/); la ruta completa de resultados temporales se imprime al terminar.

La prueba de fallo intermedio instala una restricción **solo en la base temporal** que rechaza el segundo cambio de RF-03. No existe parámetro ni encabezado de simulación de fallos en la API de aplicación.

## Alcance de la entrega

El mapa visual es una referencia navegable; no es un editor BPMN. Neo4j y sus herramientas de importación se conservan en `NOSQL/`, pero el cálculo automático de rutas no se integra en el flujo REST de esta entrega. El historial de Git conserva las fechas y autores reales. La especificación pide grupos de 2–5 estudiantes y aquí se declara un integrante único; su aceptación académica depende del docente.
