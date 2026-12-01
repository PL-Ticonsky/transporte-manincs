# Interfaz, cuentas de prueba, transacciones y endpoints

Actualización: 1 de diciembre de 2026.

## Acceso en dos pantallas

1. **Cédula:** introducir el número sin puntos ni espacios y pulsar Continuar. Esta pantalla solo valida el formato local; no comprueba ni revela si una cuenta existe.
2. **Contraseña:** la segunda pantalla muestra la cédula elegida, permite cambiarla, mostrar/ocultar la contraseña y autenticarse contra PostgreSQL.
3. **Espacio de trabajo:** muestra los módulos y operaciones autorizados por la base para esa conexión. Las cuentas con varias especializaciones acumulan accesos.

La aplicación debe abrirse desde la API (`http://127.0.0.1:8080/` con el puerto predeterminado). Abrir `index.html` mediante `file://` permite ver el acceso, pero no autenticar: la página muestra cómo abrir la aplicación correctamente.

## Organización de la interfaz

La organización toma como referencia las bandejas de [ProcessMaker Cases 3.2](https://wiki.processmaker.net/3.2/Cases/Cases) y el mapa de [Processes / Designer](https://wiki.processmaker.net/3.2/Processes): barra superior azul, navegación lateral, bandeja central y herramientas de consulta. Se mantiene la identidad visual de Transporte Manints.

- **Mi trabajo:** bandeja inicial según los roles, navegación por módulos autorizados, búsqueda de módulos, búsqueda en los registros de la página, ordenación por columna, estados y filtros de avance. Los contadores y filtros se refieren a la página cargada; no simulan totales globales.
- **Detalle del registro:** diálogo con etiquetas legibles, campos protegidos deshabilitados y errores dentro del formulario. Crear, editar y eliminar depende de permisos reales y reglas del backend.
- **Mapa del proceso:** esquema navegable de solicitud, cotización, pago, programación, viaje y liquidación, con carriles, tareas, eventos y compuerta de decisión. Ofrece zoom, ajuste y acceso a las bandejas permitidas. Es una referencia visual del flujo; no es un editor BPMN, un motor de procesos ni la representación del estado de un caso individual.
- **Mis endpoints:** solo muestra los métodos autorizados según `/api/catalogo`; permite abrir las consultas y explica las transacciones. Las auditorías mantienen solo GET.

Ocultar botones no sustituye la seguridad: los controllers, servicios, permisos y políticas RLS siguen protegiendo cada petición. Las credenciales no se guardan en localStorage ni sessionStorage y se descartan al cerrar sesión.

## Cuentas de prueba

Estas cuentas proceden de los scripts maestros de población y habilitación. No representan una auditoría de las credenciales actuales de la base `transporte`. La contraseña definida para todas las cuentas de prueba es **123**.

| Cédula / usuario PostgreSQL | Nombre | Roles | Contraseña | Ficha |
|---|---|---|---|---|
| 1000000001 | Ana Torres | Sudo | `123` | Activo |
| 1000000002 | Luis Moreno | Analista | `123` | Activo |
| 1000000003 | Carlos Rojas | Administrador | `123` | Activo |
| 1000000004 | Maria Diaz | Gerente | `123` | Activo |
| 1000000005 | Pedro Vargas | Conductor | `123` | Activo |
| 1000000006 | Laura Gomez | Conductor | `123` | Activo |
| 1000000007 | Jorge Castro | Conductor | `123` | Activo |
| 1000000008 | Sofia Ramirez | Conductor | `123` | Activo |
| 1000000009 | Diego Perez | Conductor, Propietario | `123` | Activo |
| 1000000010 | Elena Ruiz | Propietario | `123` | Activo |
| 1000000011 | Camila Lopez | Analista | `123` | Activo |
| 1000000012 | Andres Silva | Administrador | `123` | Activo |
| 1000000013 | Natalia Ortiz | Gerente | `123` | Activo |
| 1000000014 | Felipe Reyes | Gerente | `123` | Activo |
| 1000000015 | Daniela Mora | Conductor | `123` | Activo |
| 1000000016 | Ricardo Leon | Propietario | `123` | Activo |
| 1000000017 | Paula Mejia | Propietario | `123` | Activo |
| 1000000018 | Oscar Gil | Gestor de rutas | `123` | Inactivo |

La cuenta **1000000018** tiene LOGIN PostgreSQL, pero su ficha aparece inactiva: la API rechaza su acceso hasta habilitarla en una base de prueba. La suite la activa exclusivamente en su clúster temporal para verificar el gestor; no cambia la población original.

La cuenta **1000000015** tiene la ficha activa, pero su conductor está suspendido. Puede autenticarse y consultar lo permitido, pero no ser asignada como conductor de un manifiesto nuevo.

La cuenta **1000000009** permite probar la unión de conductor y propietario. No se inventó una contraseña para las cuentas administrativas de instalación.

## Bandejas y operaciones por rol

La interfaz deriva las capacidades del catálogo autenticado, en vez de mantener una segunda matriz de permisos desconectada de PostgreSQL. La bandeja inicial preferida es:

| Rol | Inicio | Operaciones características |
|---|---|---|
| Usuario base | Perfil o primer módulo permitido | Consulta y actualización de columnas autorizadas de su perfil; consulta de multas propias. |
| Gerente | Solicitudes | Crear y actualizar solicitudes de su bodega; modificar su bodega y consultar el contexto comercial. |
| Analista | Cotizaciones | Consultar solicitudes, rutas y cargas; crear y actualizar cotizaciones propias sujetas a las reglas de pago. |
| Administrador | Manifiestos | Crear y actualizar manifiestos, liquidaciones, arriendos y tipos de carga, según permisos. |
| Conductor | Manifiestos | Consultar sus manifiestos, salario y liquidaciones; no crear ni modificar viajes. |
| Propietario | Tractocamiones | Consultar sus equipos y movimientos; registrar vehículos y actualizar las columnas autorizadas. |
| Gestor de rutas | Rutas | Gestionar rutas y segmentos, incluida eliminación cuando las referencias lo permiten. |
| Sudo | Auditoría de usuario | Lectura global, incluido el historial; no obtiene escrituras operativas por abrir la interfaz. |

El alta conjunta necesita los permisos de crear solicitud y cotización y una especialización de analista válida. Ninguna cuenta sintética original combina gerente y analista; la suite prepara esa combinación solo en su base temporal para probar el caso conjunto.

## Transacciones existentes

Las operaciones siguientes pasan por el servicio y el bean transaccional, con aislamiento **SERIALIZABLE** y rollback ante excepciones. No son nuevas transacciones PL/pgSQL ni procedimientos almacenados.

| Caso de uso | Qué queda dentro de la transacción |
|---|---|
| Alta individual (`POST`) | Reserva de idempotencia, validaciones, INSERT, auditoría automática y almacenamiento del resultado. |
| Actualización (`PUT`) | Lectura/bloqueo del registro, control de columnas, validaciones y UPDATE con su auditoría. |
| Eliminación (`DELETE`) | Lectura/bloqueo, verificación de referencias y DELETE cuando está autorizado. |
| Solicitud con cotización | INSERT de solicitud, cálculo e INSERT de cotización; si falla el segundo, se revierte el primero. |
| Asignación de manifiesto | Verificación de pago, conductor, licencia, equipos, capacidad, refrigeración, ruta y ocupación; luego persistencia y auditoría. |
| Liquidación | Comprobación del cierre del manifiesto, obtención de base y cálculo de comisión, descuento y total; persistencia y auditoría. |
| Cambio de condiciones de recursos | Protección de asignaciones activas antes de cambiar condiciones de vehículos, rutas y referencias relacionadas. |
| Vigencia salarial | Rechazo de intervalos de salario superpuestos por conductor. |

El reintento ocurre **fuera** del bean transaccional y repite la operación completa, como máximo tres intentos, solo para SQLSTATE `40001` o `40P01`. El POST reutilizado con el mismo `Idempotency-Key` y cuerpo devuelve el resultado anterior sin duplicar el alta; cambiar el cuerpo con la misma clave produce 409.

Los filtros de bandeja y el mapa no crean nuevos endpoints ni transacciones ficticias.

## Endpoints existentes

Hay **202 combinaciones de método y ruta** de API: 145 operaciones sobre las 29 entidades operativas, 48 consultas sobre 24 auditorías, el alta conjunta y las dos rutas de sesión/catálogo. Los archivos estáticos no se cuentan.

### Sesión y catálogo

- `GET /api/sesion`
- `GET /api/catalogo`

### Entidades operativas

Cada fila tiene las dos rutas de colección indicadas y las tres rutas de detalle. Normalmente el detalle es `/recurso/{id}`; los segmentos usan la clave compuesta `/segmentos-ruta/{id_ruta}/{orden_segmento}`.

| Recurso | Colección | Detalle |
|---|---|---|
| `/administradores` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/analistas` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/arriendos-semirremolque` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/arriendos-tractocamion` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/bodegas` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/conductores` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/cotizaciones` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/departamentos` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/gerentes` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/gestores-rutas` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/liquidaciones-conductor` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/liquidaciones-semirremolque` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/liquidaciones-tractocamion` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/manifiestos` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/multas` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/municipios` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/pagos-proveedor` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/propietarios` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/proveedores` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/rutas` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/salarios-base` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/segmentos-ruta` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/semirremolques` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/solicitudes` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/sudos` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/telefonos` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/tipos-carga` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/tractocamiones` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |
| `/usuarios` | `GET`, `POST` | `GET`, `PUT`, `DELETE` |

Los GET de colección admiten `?limite=100&desplazamiento=0`, con límite de 1 a 500. POST devuelve 201; PUT, 200; DELETE, 204, siempre que los permisos, reglas y relaciones permitan la operación.

### Operación conjunta

- `POST /solicitudes/con-cotizacion`

### Auditorías

Cada recurso tiene `GET /auditorias/entidad` y `GET /auditorias/entidad/{id}`; no expone POST, PUT ni DELETE.

- `/auditorias/admin`
- `/auditorias/analista`
- `/auditorias/arriendo-semirremolque`
- `/auditorias/arriendo-tractocamion`
- `/auditorias/bodega`
- `/auditorias/conductor`
- `/auditorias/cotizacion-solicitud`
- `/auditorias/gerente`
- `/auditorias/gestor-rutas`
- `/auditorias/liquidacion-conductor`
- `/auditorias/liquidacion-semirremolque`
- `/auditorias/liquidacion-tractocamion`
- `/auditorias/manifiesto`
- `/auditorias/multa`
- `/auditorias/propietario`
- `/auditorias/proveedor`
- `/auditorias/ruta`
- `/auditorias/salario-base`
- `/auditorias/semirremolque`
- `/auditorias/sudo`
- `/auditorias/telefono`
- `/auditorias/tipo-carga`
- `/auditorias/tractocamion`
- `/auditorias/usuario`

## Validación y alcance

La suite `python3 tests/integracion.py --interfaz` crea PostgreSQL temporal, ejecuta los SQL y las pruebas HTTP, verifica el navegador y detiene los servicios al terminar. No se conecta a `transporte`.

La validación de interfaz cubre el acceso en dos pasos, contraseña incorrecta, cambio de cédula, mostrar/ocultar contraseña, aislamiento del propietario, edición autorizada, campos protegidos, filtros, endpoints por permisos, mapa, zoom, bandejas de todos los perfiles, usuario multirrol, móvil y cierre de sesión. La última ejecución final tiene 136 comprobaciones HTTP/SQL correctas y siete grupos de comprobaciones de navegador, incluyendo los procedimientos, la concurrencia y el rollback del pago.

## Demostración local de la versión final

Ejecutar `python3 API/tests/demostracion.py` desde la raíz. La vista temporal queda en `http://127.0.0.1:18094/`, con base `backend_prueba` en un clúster independiente, puerto 55450. Las cuentas sintéticas usan `123`; en esta copia se habilita el gestor y el gerente 1000000004 reúne temporalmente el rol analista para comprobar el alta conjunta. Los maestros de población y la base `transporte` no se modifican.

La herramienta imprime los ID de dos cotizaciones aceptadas: una permite confirmar con éxito y la otra tiene un CHECK exclusivo del entorno temporal para demostrar un fallo después de guardar el pago. Detener con Ctrl+C. No instalar ese CHECK en una base de trabajo.

## Operaciones finales integradas

En Operaciones se muestran los formularios y reportes autorizados: registrar solicitud (gerente), crear cotización (analista), confirmar pago (gerente de la bodega o admin), rutas con segmentos y disponibilidad. Los tres primeros llaman los procedimientos SQL. La confirmación es RF-03 y marca también la cotización pagada. El alta conjunta adicional se muestra solo si la cuenta reúne ambos permisos.

Errores de negocio y RAISE EXCEPTION controlado: HTTP 400. Restricciones de integridad: HTTP 409. Las evidencias finales y el guion de demostración están en docs/ de la raíz. El acceso a la demostración solo existe mientras su proceso temporal está en ejecución; para preparar otra ejecutar `python3 API/tests/demostracion.py`.
