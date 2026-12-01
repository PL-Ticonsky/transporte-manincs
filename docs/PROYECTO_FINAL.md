# Proyecto final: Transporte Manints

## Descripción del sistema

Transporte Manints gestiona el transporte de carga desde la solicitud hasta la liquidación. Centraliza referencias comerciales y recursos operativos para evitar pagos parciales, asignaciones incompatibles y cálculos manuales inconsistentes.

Los gerentes registran solicitudes y confirman pagos de su bodega; los analistas cotizan; los administradores programan viajes y liquidaciones; los propietarios consultan sus equipos; los conductores consultan sus viajes; los gestores mantienen rutas y Sudo dispone de consulta global conforme a permisos.

El sistema usa Java 17+, Spring Boot, Spring MVC, JdbcTemplate y PostgreSQL. La interfaz web se sirve desde la API. Cada petición conecta con el usuario PostgreSQL autenticado para conservar RLS y auditoría por identidad.

Integrante único: Josué Urrego López, código 20222020131. Responsable de análisis, modelo, SQL, API, interfaz, pruebas y documentación. Fecha: 1 de diciembre de 2026.

Se conservan 53 tablas del modelo y se añade una tabla técnica de idempotencia. Existen 29 recursos CRUD, 24 auditorías de consulta, tres endpoints que llaman procedimientos y dos reportes demostrativos.

Alcance: la interfaz incluye acceso separado por cédula y contraseña, bandejas y mapa navegable. El mapa no es un editor BPMN. El cálculo de rutas con Neo4j queda fuera del flujo REST final; el material NoSQL se conserva por separado.

## Casos de uso

| Código / caso | Actor y comportamiento |
|---|---|
| RF-01. Registrar solicitud | Gerente. Registra carga, origen y destino mediante procedimiento; deja la solicitud pendiente. |
| RF-02. Crear cotización | Analista. Calcula tarifa por peso y distancia y actualiza la solicitud a cotizada. |
| RF-03. Confirmar pago (principal) | Gerente / admin. Guarda pago realizado y estado pagada conjuntamente; revierte todo ante un fallo. |
| RF-04. Aceptar cotización | Analista. Actualiza una cotización visible antes de confirmar su pago. |
| RF-05. Programar manifiesto | Administrador. Asigna pago, conductor, ruta y equipos sin ocupaciones incompatibles. |
| RF-06. Finalizar viaje | Administrador. Actualiza el manifiesto y sus datos de cierre. |
| RF-07. Liquidar conductor | Administrador. Calcula comisión, descuentos y neto de un manifiesto finalizado. |
| RF-08. Liquidar equipos | Administrador. Genera liquidaciones de tractocamión y semirremolque sin duplicarlas. |
| RF-09. Consultar vehículos propios | Propietario. Consulta y actualiza las columnas autorizadas de sus equipos. |
| RF-10. Consultar viajes propios | Conductor. Consulta los manifiestos asignados a su cédula. |
| RF-11. Gestionar rutas | Gestor de rutas. Crea, consulta, modifica y elimina rutas y segmentos permitidos. |
| RF-12. Consultar auditoría | Sudo / rol autorizado. Consulta cambios, momento y actor sin modificar el historial. |
| RF-13. Consultar disponibilidad | Rol autorizado. Consulta la proyección con JOINs limitada por identidad. |
| RF-14. Consultar segmentos por ruta | Rol autorizado. Obtiene rutas visibles y cantidad de segmentos con subconsulta. |
| RF-15. Registrar salario base | Administrador. Registra vigencias salariales sin superposición. |

## Modelo entidad-relación

El diagrama completo se genera del catálogo PostgreSQL exportado por la instalación probada. Contiene las 54 tablas, sus columnas, PK, FK, UNIQUE y cardinalidades físicas. Los archivos diagrama-er.svg y diagrama-er.pdf son ampliables y forman parte del entregable.

![Modelo entidad-relación](resumen-er.png)

Resumen del flujo comercial, operativo y financiero. Para leer todas las tablas, abrir el diagrama completo; este esquema es una vista parcial del flujo.

Una FK no nula implica un padre por fila; una FK única limita a un hijo por padre. Sin UNIQUE hay 0..N hijos. Las auditorías históricas sin FK no se dibujan como relaciones físicas. audit_multa conserva la FK declarada en el DDL.

api_idempotencia se identifica por (cedula, clave), conserva huella/respuesta y tiene RLS propio. No altera las claves de las entidades del dominio. MODELO.md documenta cada columna y restricción del catálogo real.

## Procedimientos, triggers y seguridad

| Objeto | Propósito y ejecución |
|---|---|
| sp_registrar_solicitud | RF-01: valida referencias, peso, descripción y fechas; inserta solicitud. SECURITY INVOKER. |
| sp_crear_cotizacion | RF-02: bloquea solicitud pendiente, inserta cotización calculada y cambia solicitud a cotizada. |
| sp_confirmar_pago | RF-03: verifica actor/bodega, bloquea cotización, proveedor y pago; guarda pago y estado pagada. |
| BEFORE analista activo | Rechaza el INSERT o cambio de analista si su ficha no existe o está inactiva; se demuestra mediante HTTP. |
| AFTER auditoría | Inserta datos anteriores/nuevos en otra tabla, con session_user como actor y dentro de la misma transacción. |

Los tres procedimientos se invocan con CALL parametrizado desde JdbcTemplate. Los errores RAISE EXCEPTION de negocio llegan como 400 con su mensaje; un registro ajeno/no visible devuelve 404 y las restricciones devuelven 409.

transporte_operador y transporte_auditor son roles NOLOGIN, sin miembros ni privilegios administrativos ni BYPASSRLS. Las rutinas definer usan nombres calificados, search_path fijo y session_user para autorizar. PUBLIC no tiene EXECUTE. El gerente no recibe escritura genérica sobre pagos.

Las reglas complejas de manifiestos y liquidaciones permanecen en Java. La integración de procedimientos cumple el requisito académico sin trasladar toda la aplicación a PostgreSQL.

## Diseño transaccional del caso principal

Se conserva RF-03 Confirmar pago de la segunda entrega. POST /operaciones/confirmar-pago recibe idCotizacion y NIT opcional. El servicio @Transactional envuelve CALL, la reserva idempotente, el resultado y la auditoría. No hay COMMIT dentro del procedimiento.

| Orden | Operación |
|---|---|
| 1 | Reservar clave idempotente por actor y comprobar que el cuerpo coincide. |
| 2 | Validar sesión activa gerente/admin y bloquear cotización con FOR UPDATE OF c. |
| 3 | Verificar bodega, estado aceptada y proveedor correspondiente. |
| 4 | Leer proveedor activo con FOR SHARE y bloquear pago existente con FOR UPDATE. |
| 5 | Insertar o actualizar pago realizado, cambiar cotización a pagada y ejecutar AFTER. |
| 6 | Guardar respuesta idempotente y confirmar; ante excepción revertir todos los cambios. |

La transacción es SERIALIZABLE. El orden del caso principal es cotización → proveedor → pago. Dos confirmaciones concurrentes se serializan o provocan 40001; el servicio reintenta la transacción completa hasta tres veces. Solo reintenta 40001/40P01. UNIQUE(id_cotizacion) protege además la rama de INSERT.

La prueba concurrente usa dos cuentas autorizadas, espera exactamente un 200, un 400 y un solo pago. Una repetición con la misma Idempotency-Key devuelve la respuesta guardada; con otra clave ve la cotización pagada y se rechaza. El detalle está en TRANSACCION.md.

## Evidencia real de rollback

La prueba instala únicamente en el clúster temporal un CHECK que prohíbe cambiar una cotización concreta a pagada. El procedimiento ya escribió el pago cuando falla la actualización de cotización. Se verifica el estado completo antes y después, no solo el código HTTP.

| Dato | Antes | Después del fallo |
|---|---|---|
| Cotización | 16 | 16 |
| Estado | aceptada | aceptada |
| Pagos de esa cotización | 0 | 0 |
| Filas de auditoría | 2 | 2 |
| Reserva idempotente residual | 0 | 0 |
| Respuesta HTTP | — | 409 |

Respuesta: Los datos incumplen una regla de valores, fechas, estados o cálculos. Los objetos JSON antes/después son iguales. El archivo evidencias/rollback-pago.json conserva los datos completos y rollback_verificado=true.

![Evidencia real de rollback](evidencias/pago-rollback.png)

La interfaz también ejecuta el caso con éxito y muestra el mensaje de una nueva confirmación inválida. No existe un parámetro de simulación de fallos en la API; la restricción se crea solo por las herramientas de prueba.

## API, interfaz, consultas e índices

| Método y ruta | Comportamiento |
|---|---|
| POST /operaciones/solicitudes | RF-01 mediante CALL, devuelve 201. |
| POST /operaciones/cotizaciones | RF-02 mediante CALL, devuelve 201. |
| POST /operaciones/confirmar-pago | RF-03 mediante CALL, devuelve 200. |
| GET /reportes/rutas | Subconsulta correlacionada que cuenta segmentos por ruta. |
| GET /reportes/disponibilidad | Consulta la VIEW disponibilidad_manifiestos con JOINs y filtro por session_user. |
| GET /api/operaciones | Devuelve capacidades efectivas EXECUTE/SELECT. |
| GET/POST/PUT/DELETE /recurso | 29 entidades operativas; auditorías solo GET. |

Los códigos son 200/201/204 al completar; 400 en entrada o regla de negocio; 401 sin credenciales válidas; 403 sin permiso; 404 no encontrado/no visible; 409 en CHECK, NOT NULL, UNIQUE, FK o conflicto. El contexto SQL y las contraseñas no se exponen.

La interfaz consume HTTP, no la base directamente. El acceso tiene dos pantallas y presenta bandejas, CRUD, formularios de los tres casos de uso, reportes y errores del servidor según permisos. Las credenciales se conservan solo en memoria y se descartan al salir.

Índices comentados: ix_cotizacion_solicitud_id_solicitud para búsquedas comerciales por solicitud; ix_manifiesto_conductor_inicio para viajes/ocupación por conductor y fecha; ix_tractocamion_propietario para equipos propios. No se cuentan como sustituto los índices implícitos de PK/UNIQUE.

## Instalación, pruebas y trazabilidad

En una base vacía, ejecutar con cuenta de instalación SUPERUSER: psql -X -v ON_ERROR_STOP=1 -d manints_pruebas -f sql/00_instalar.sql. Los once scripts numerados referencian los maestros conservados: estructura, datos, roles, RLS, normalización, auditoría, funciones, cuentas, vista/backend, procedimientos y índices. No incluyen limpieza ni restauración.

Configurar TRANSPORTE_DB_URL con JDBC a esa base y esquema public. En API ejecutar mvn spring-boot:run y abrir http://127.0.0.1:8080/. PORT y TRANSPORTE_BIND permiten cambiar puerto y escucha. Las cuentas sintéticas están en API/GUIA_PRUEBAS.md.

Última evidencia incluida: 136/136 comprobaciones HTTP/SQL correctas y 7 grupos de comprobaciones de navegador, sin errores JavaScript. Incluyen instalación, recursos CRUD, RLS, procedimientos, BEFORE/AFTER, vista, subconsulta, índices, idempotencia, concurrencia y rollback desde HTTP e interfaz.

Reproducir: preparar dependencias Maven y ejecutar python3 API/tests/integracion.py --interfaz. Requiere herramientas PostgreSQL, JDK y Playwright/Chromium. Compila e instala en directorios temporales, con puertos 55448/18092, y detiene ambos servicios al terminar. No abre transporte.

REQUISITOS.md mapea R1–R9 a archivos y evidencias. Los resultados JSON y capturas seleccionadas están en docs/evidencias. El catálogo usado para generar el ER está en evidencias/esquema.json. La prueba de rollback no se instala en el entorno de aplicación.

## Entrega y sustentación

Repositorio de entrega: https://github.com/PL-Ticonsky/transporte-manincs. Conserva el historial anterior y añade cambios reales por componente. No se alteran fechas, no se atribuyen autores ficticios ni se divide el trabajo para aparentar participación de otras personas.

Autor único: Josué Urrego López. El enunciado indica grupos de 2–5 estudiantes; este entregable declara su autoría real y la aceptación del formato individual corresponde al docente. La entrega se solicita para el 1 de diciembre de 2026 antes de las 11:59 p. m.

La sustentación dura 15 minutos: 7 de demostración y 8 de preguntas. Guion: mostrar CRUD, registrar/cotizar, confirmar pago exitoso, repetir con fallo intermedio y consultar antes/después en DBeaver/pgAdmin; después explicar BEFORE, AFTER, vista, subconsulta, índices y concurrencia.

Preparar entorno aislado: python3 API/tests/demostracion.py. La herramienta ejecuta pruebas, mantiene una API temporal e imprime URL, conexión e IDs de las cotizaciones de éxito y rollback. Ctrl+C detiene sus procesos. No usar los CHECK de demostración en una base de trabajo.

Josué debe poder explicar CALL y FUNCTION, rollback, bloqueos de fila, SERIALIZABLE, reintentos, idempotencia, GRANT/RLS, roles definer y la propagación de errores. El uso de IA está permitido por el enunciado, pero la comprensión del código y las respuestas de sustentación son responsabilidad del autor.

Fuentes del entregable: enunciado BDAvanzadas_ProyectoFinal(1).docx; Entrega2.pdf del proyecto; scripts maestros y código fuente; resultados de la instalación temporal. Las evidencias incluidas proceden de ejecuciones reales.
