# Transporte Manints — backend JDBC e interfaz inicial

Implementación actualizada el 1 de diciembre de 2026. Java 17, Spring Boot 4.1.1, Spring MVC, JdbcTemplate y PostgreSQL. La interfaz inicial está en `src/main/resources/static/` y se sirve con la API. El prototipo React de `frontend/` se conserva por separado; no hace falta iniciarlo para utilizar esta interfaz.

## Arquitectura

`Controller → TransporteService → Repository → PostgreSQL`.

- Los 53 modelos de tablas conservan sus campos. `Usuario.passwordHash` queda excluido de entrada y salida JSON.
- Cada tabla tiene su repositorio con columnas, SQL parametrizado y conversión explícita de filas. Hay 29 recursos operativos con altas, consultas, actualización y eliminación sujetas a permisos; las 24 auditorías solo tienen GET.
- Los controllers reciben HTTP y delegan. No contienen SQL ni cálculos comerciales.
- La aplicación conserva su límite transaccional en Java/JdbcTemplate. RF-01, RF-02 y RF-03 usan los procedimientos integrados de la entrega 2; las reglas complejas de manifiestos y liquidaciones siguen en Java.
- `OperacionTransaccional` es otro bean: `@Transactional(rollbackFor=Exception.class, isolation=SERIALIZABLE)` envuelve cada modificación y el alta conjunta.
- `TransaccionConReintento` queda fuera de ese proxy. Repite hasta tres intentos completos solo para SQLSTATE `40001` y `40P01`, incluyendo fallos al confirmar. No se captura un error SQL para continuar dentro de una transacción abortada.
- Los triggers existentes siguen registrando auditoría dentro de la misma transacción.

La presentación S5 se usó como referencia para separación de capas, SQL parametrizado, límites transaccionales, rollback, SQLSTATE, concurrencia, reintentos e idempotencia. Su ejemplo de TicketUD no se ejecutó ni se importó como parte del proyecto de transporte.

## Base de datos e instalación

La conexión predeterminada es `jdbc:postgresql://localhost:5432/transporte?currentSchema=public`. No se configura `postgres` como identidad automática de la aplicación. La API no crea, borra ni puebla tablas al iniciar.

Primero deben estar instalados los SQL maestros de `../SQL`: DDL, población si es una base de prueba vacía, roles/GRANT, RLS, normalización, auditoría, funciones de consulta y cuentas PostgreSQL. No se deben ejecutar `ClearDB` ni `Restaurar registros` para actualizar una base que se quiera conservar.

Para instalación completa en una base vacía usar `../sql/00_instalar.sql` desde la raíz del proyecto. En una copia de desarrollo ya instalada, el complemento siguiente debe ir seguido de `SQL/FUNCIONES ALMACENADAS/3. Procedimientos de negocio.sql` y `SQL/DDL/3. Indices de consulta.sql`. No ejecutar población sobre datos existentes.

El complemento original es:

```bash
psql -h 127.0.0.1 -U postgres -d transporte -v ON_ERROR_STOP=1 -f sql/03_soporte_backend.sql
```

Este complemento:

1. Completa únicamente lecturas de contexto operativo para `admin` y lectura de segmentos para `analista`. No concede nuevas escrituras sobre las tablas comerciales.
2. Crea `disponibilidad_manifiestos`, una vista con los identificadores de recursos, intervalos, pesos y refrigeración necesarios para validar ocupación. Permite a los administradores detectar conflictos entre distintos administradores sin darles lectura de todos los campos de manifiestos ajenos. Propietarios, gerentes y analistas ven la proyección que corresponde a sus relaciones; el gestor dispone de la información operativa de rutas. No se publica como recurso HTTP.
3. Crea `api_idempotencia`, tabla técnica independiente de las 53 tablas del modelo, con clave primaria `(cedula, clave)`, RLS por identidad y permisos limitados a sus propias operaciones. No se publica como CRUD. La reserva y la respuesta se confirman junto con el cambio de negocio.

La vista debe pertenecer a la cuenta de instalación. El complemento se probó sobre una base temporal; no se aplicó a la base de trabajo `transporte`.

Las copias `sql/01_ddl_transporte.sql` y `sql/02_poblacion_sintetica.sql` están sincronizadas con los maestros. No sustituyen los scripts de seguridad ni son migraciones para ejecutar sobre tablas existentes.

## Ejecutar

Desde `API/`:

```bash
mvn spring-boot:run
```

Abrir `http://127.0.0.1:8080/`. El acceso tiene dos pantallas: primero cédula y después contraseña. Tras autenticarse se muestran la bandeja por rol, el mapa de referencia y los endpoints permitidos. La ficha de usuario debe estar activa; las cuentas PostgreSQL de instalación con SUPERUSER también pueden acceder para administración técnica.

| Variable | Uso |
|---|---|
| `TRANSPORTE_DB_URL` | URL JDBC alternativa; el esquema de los scripts es `public`. |
| `PORT` | Puerto HTTP; predeterminado 8080. |
| `TRANSPORTE_BIND` | Dirección de escucha; predeterminada 127.0.0.1. |

Las credenciales de cada petición viajan mediante HTTP Basic, se validan contra PostgreSQL y se usan en la conexión JDBC de esa petición. `session_user` es la identidad real, por lo que RLS y la auditoría conservan su significado. Se eliminan del contexto del hilo al terminar. No hay pool compartido entre identidades ni suplantación mediante un encabezado de cédula. Esta primera implementación abre conexiones por usuario; un despliegue mayor requerirá diseñar un pool acotado por identidad.

La interfaz mantiene la autorización solo en memoria, sin localStorage ni cookies, y la descarta al cerrar sesión. Para acceso remoto se requiere HTTPS; la escucha local predeterminada evita publicar el acceso HTTP en la red.

El backend respeta la matriz PostgreSQL: exponer un endpoint no concede permiso para usarlo. Por ejemplo, registrar un pago sigue requiriendo una cuenta a la que la base conceda esa escritura. Crear filas en tablas de especialización no crea cuentas LOGIN ni concede roles PostgreSQL; esa habilitación continúa siendo administrativa.

## Endpoints

- `GET /api/sesion`: identidad y roles de la conexión.
- `GET /api/catalogo`: recursos, campos y permisos efectivos para la interfaz.
- `GET /recurso?limite=100&desplazamiento=0`: lista paginada, límite de 1 a 500.
- `GET /recurso/{clave}`: un registro visible para el usuario.
- `POST /recurso`: alta, devuelve 201 y el objeto persistido.
- `PUT /recurso/{clave}`: actualización con el objeto completo; las claves, fechas de creación y columnas sin permiso se conservan o rechazan si se intenta cambiarlas.
- `DELETE /recurso/{clave}`: elimina si lo permiten permisos, reglas y FK; devuelve 204.
- `POST /solicitudes/con-cotizacion`: alta conjunta atómica. La cuenta necesita ambas capacidades y su especialización de analista registrada.

Las auditorías solo implementan lista y búsqueda por `idAuditoria`. No hay altas, edición ni eliminación del historial desde HTTP.

| Entidad | Ruta | Clave de búsqueda |
|---|---|---|
| Bodega | `/bodegas` | {id} |
| CotizacionSolicitud | `/cotizaciones` | {id} |
| PagoProveedor | `/pagos-proveedor` | {id} |
| Proveedor | `/proveedores` | {id} |
| Solicitud | `/solicitudes` | {id} |
| TipoCarga | `/tipos-carga` | {id} |
| LiquidacionConductor | `/liquidaciones-conductor` | {id} |
| LiquidacionSemirremolque | `/liquidaciones-semirremolque` | {id} |
| LiquidacionTractocamion | `/liquidaciones-tractocamion` | {id} |
| Multa | `/multas` | {id} |
| SalarioBase | `/salarios-base` | {id} |
| ArriendoSemirremolque | `/arriendos-semirremolque` | {id} |
| ArriendoTractocamion | `/arriendos-tractocamion` | {id} |
| Semirremolque | `/semirremolques` | {id} |
| Tractocamion | `/tractocamiones` | {id} |
| Admin | `/administradores` | {id} |
| Analista | `/analistas` | {id} |
| Conductor | `/conductores` | {id} |
| Gerente | `/gerentes` | {id} |
| GestorRutas | `/gestores-rutas` | {id} |
| Propietario | `/propietarios` | {id} |
| Sudo | `/sudos` | {id} |
| Telefono | `/telefonos` | {id} |
| Usuario | `/usuarios` | {id} |
| Manifiesto | `/manifiestos` | {id} |
| Ruta | `/rutas` | {id} |
| RutaSegmento | `/segmentos-ruta` | {id_ruta}/{orden_segmento} |
| Departamento | `/departamentos` | {id} |
| Municipio | `/municipios` | {id} |

### Auditorías

- `/auditorias/bodega`
- `/auditorias/cotizacion-solicitud`
- `/auditorias/proveedor`
- `/auditorias/tipo-carga`
- `/auditorias/liquidacion-conductor`
- `/auditorias/liquidacion-semirremolque`
- `/auditorias/liquidacion-tractocamion`
- `/auditorias/multa`
- `/auditorias/salario-base`
- `/auditorias/arriendo-semirremolque`
- `/auditorias/arriendo-tractocamion`
- `/auditorias/semirremolque`
- `/auditorias/tractocamion`
- `/auditorias/admin`
- `/auditorias/analista`
- `/auditorias/conductor`
- `/auditorias/gerente`
- `/auditorias/gestor-rutas`
- `/auditorias/propietario`
- `/auditorias/sudo`
- `/auditorias/telefono`
- `/auditorias/usuario`
- `/auditorias/manifiesto`
- `/auditorias/ruta`

## Reglas implementadas en Java

- Solicitudes: bodega y proveedor activos, carga activa y peso positivo.
- Cotizaciones: analista autenticado, datos de la solicitud y peso consultados en la base, tarifa y distancia positivas, total calculado por el servidor. No se modifica una cotización con pago confirmado.
- Pagos: proveedor correspondiente a la bodega y cotización aceptada para confirmar el pago; fecha asignada al confirmar si falta.
- Manifiestos: pago realizado, proveedor correspondiente, ruta disponible, conductor habilitado, licencia vigente al inicio en hora de Colombia, equipos disponibles, capacidad de carga y arrastre suficientes, refrigeración cuando corresponde y ausencia de intervalos incompatibles.
- Recursos y referencias de manifiestos activos: se rechazan cambios de condiciones que invalidarían asignaciones vigentes. La proyección de disponibilidad permite validar también asignaciones hechas por otros administradores.
- Liquidaciones: manifiesto finalizado con fecha, base obtenida de la cotización al crear, porcentajes válidos, comisión y total calculados en servidor, descuentos dentro de la comisión y fechas de pago coherentes. UNIQUE impide duplicarlas por tipo y manifiesto.
- Salarios: vigencias no superpuestas por conductor.
- PostgreSQL conserva los CHECK, FK, UNIQUE y los permisos por columnas del modelo.

No se inventaron tolerancias de acoplamiento ni un catálogo regulatorio de licencias. La consulta y administración de rutas está implementada, pero el cálculo automático y la validación de continuidad contra Neo4j quedan fuera de esta interfaz inicial. La exclusividad de arriendos requiere una regla de negocio definida antes de prohibir solapamientos.

## Idempotencia y errores

Enviar `Idempotency-Key` con un UUID por intención de alta y reutilizarlo cuando se repita la misma petición. La interfaz lo hace automáticamente. La clave y la huella del cuerpo se reservan en la misma transacción; repetir el mismo POST devuelve el resultado guardado, sin crear otro registro. Reutilizar la clave con otros datos devuelve 409. Si se omite el encabezado, el servidor genera una clave para sus reintentos internos; para reintentos del cliente se debe enviar la misma clave explícita.

La clasificación de errores usa SQLSTATE, no el texto de PostgreSQL:

| HTTP | Significado |
|---|---|
| 400 | JSON, tipos, clave de idempotencia o paginación inválidos. |
| 401 | Credenciales ausentes o incorrectas. |
| 403 | Cuenta inactiva, columna protegida u operación sin permiso. |
| 404 | Registro inexistente o no visible para la cuenta. |
| 409 | Duplicado, referencias incompatibles, clave reutilizada o concurrencia agotada. |
| 400 | Regla de negocio incumplida; mensaje controlado de procedimiento o trigger. |
| 409 | CHECK, NOT NULL, UNIQUE o FK incumplidos. |
| 503 | No se pudo autenticar contra la base disponible. |

Los errores tienen `codigo` y `error`. No se devuelven nombres de restricciones, SQL ni contraseñas. Los detalles técnicos inesperados van al registro del servidor.

## Pruebas reproducibles

La suite crea un PostgreSQL temporal, compila fuera del repositorio, aplica los scripts maestros y el complemento, inicia la API local, prueba HTTP y detiene ambos servicios. No abre `transporte` ni reutiliza sus roles: usa un clúster independiente.

Requiere herramientas PostgreSQL, JDK 17+ y las dependencias del POM en `~/.m2/repository` (se pueden preparar con `mvn dependency:go-offline`). Los puertos 55448 y 18092 deben estar libres.

```bash
python3 tests/integracion.py
```

Si los maestros están en otra carpeta:

```bash
python3 tests/integracion.py --sql-root '/ruta/al/proyecto/SQL'
```

Para incluir navegador, instalar Playwright en el entorno Python de pruebas y su Chromium, y ejecutar:

```bash
python3 tests/integracion.py --interfaz
```

`PLAYWRIGHT_CHROMIUM_EXECUTABLE` permite indicar un Chromium ya instalado. Los resultados y capturas se guardan en una carpeta temporal indicada por la suite.

Verificación del 30 de noviembre de 2026: 107 pruebas HTTP correctas, incluyendo los 53 recursos, inicio de sesión por cuenta, aislamiento RLS, columnas protegidas, auditoría con actor, rollback del segundo INSERT, cálculos, dos administradores concurrentes y doble clic concurrente idempotente. El navegador comprobó acceso incorrecto/correcto, consulta de vehículos propios, edición permitida, campo protegido, guardado, ausencia de credenciales en localStorage y cierre de sesión sin errores JavaScript.

## Interfaz y cuentas de prueba

La [guía de pruebas](GUIA_PRUEBAS.md) contiene las 18 cuentas sintéticas, sus roles y estado, la contraseña de prueba, las transacciones existentes y el inventario de las 196 combinaciones de método/ruta. Explica también el acceso separado y la organización de bandejas inspirada en ProcessMaker 3.2.

## Casos de uso y reportes de la entrega final

| Método | Ruta | Resultado |
|---|---|---|
| GET | /api/operaciones | Capacidades EXECUTE/SELECT efectivas |
| POST | /operaciones/solicitudes | CALL sp_registrar_solicitud, 201 |
| POST | /operaciones/cotizaciones | CALL sp_crear_cotizacion, 201 |
| POST | /operaciones/confirmar-pago | CALL sp_confirmar_pago, 200; caso principal RF-03 |
| GET | /reportes/rutas | Subconsulta de segmentos |
| GET | /reportes/disponibilidad | Vista con JOINs y filtro por identidad |

El POST de pago recibe `{"idCotizacion": 21}` y opcionalmente `nitProveedor`. Requiere gerente de esa bodega o admin. Cambia pago y cotización conjuntamente. El CRUD técnico que confirma pagos también usa ese procedimiento; un pago confirmado no se elimina ni se modifica mediante CRUD. Las capacidades procedimentales no conceden escritura genérica a las cuentas operativas.

Los tres formularios y los reportes están en la pestaña Operaciones según permisos. El alta conjunta solicitud/cotización también tiene formulario cuando la cuenta reúne ambas capacidades. Hay 202 combinaciones de método/ruta contando los seis endpoints nuevos. Evidencias y documento final en `../docs/`.

Validación final: 136 comprobaciones HTTP/SQL y siete grupos de navegador correctos; archivos de evidencia en `../docs/evidencias/`.
