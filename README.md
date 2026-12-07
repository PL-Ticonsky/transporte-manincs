**Español** · [English](README.en.md) · [简体中文](README.zh-Hans.md)

<p align="center">
  <img src="docs/assets/portada.svg" alt="Transporte Manints. Cada proceso, en su lugar." width="100%">
</p>

<p align="center">
  <a href="#empezar">Empezar</a> ·
  <a href="API/GUIA_DEMOSTRACION.md">Guía de demostración</a> ·
  <a href="docs/entrega-final/EntregaFinal_Ampliada.pdf">Entrega final · PDF</a> ·
  <a href="docs/entrega-final/Entrega2_Ampliada_LaTeX.zip">Fuentes LaTeX</a> ·
  <a href="NOSQL/README.md">Neo4j</a>
</p>

<p align="center">
  <img alt="Java 17 o posterior" src="https://img.shields.io/badge/Java-17%2B-214675?style=flat-square">
  <img alt="Spring Boot 4.1.1" src="https://img.shields.io/badge/Spring_Boot-4.1.1-477C45?style=flat-square">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-RLS_%2B_transacciones-336791?style=flat-square">
  <img alt="Neo4j" src="https://img.shields.io/badge/Neo4j-red_vial_OSM-326D61?style=flat-square">
  <a href="docs/evidencias/resultados-http.json"><img alt="136 comprobaciones documentadas" src="https://img.shields.io/badge/Evidencia-136_comprobaciones-3E7755?style=flat-square"></a>
</p>

**Transporte Manints** es un sistema de gestión de transporte de carga. Conecta solicitudes, cotizaciones y pagos con la asignación de manifiestos y las liquidaciones de conductores y propietarios. Combina una API REST, una base PostgreSQL con seguridad por identidad y una red vial de Colombia en Neo4j.

Proyecto de **Bases de Datos Avanzadas**, Universidad Distrital Francisco José de Caldas. Autor: **Josué Urrego López**.

## Del negocio a la operación

| Gestión comercial | Operación logística | Control y trazabilidad |
|---|---|---|
| Registrar solicitudes de carga. | Asignar conductor, ruta y equipos. | Autenticar por cédula y contraseña. |
| Calcular y aceptar cotizaciones. | Validar licencia, capacidad y ocupación. | Aplicar permisos y políticas RLS. |
| Confirmar pago y cerrar cotización juntos. | Finalizar viajes y calcular liquidaciones. | Consultar auditorías y evitar duplicados. |
| Consultar bodegas y proveedores. | Administrar flota, rutas y segmentos. | Proteger vigencias salariales y recursos activos. |

## Un vistazo al aplicativo

<table>
  <tr>
    <td width="50%"><a href="docs/evidencias/login-cedula.png"><img src="docs/evidencias/login-cedula.png" alt="Primera pantalla de acceso: identificación por cédula" width="100%"></a></td>
    <td width="50%"><a href="docs/evidencias/pago-exito.png"><img src="docs/evidencias/pago-exito.png" alt="Confirmación de pago exitosa en el entorno de pruebas" width="100%"></a></td>
  </tr>
  <tr>
    <td><strong>Acceso en dos pasos</strong><br>Cédula, contraseña y espacio de trabajo según permisos.</td>
    <td><strong>Operaciones completas</strong><br>El pago y el estado de la cotización se confirman juntos.</td>
  </tr>
</table>

La interfaz incluye bandejas por rol, búsqueda, filtros, formularios, reportes, endpoints autorizados y un mapa navegable del proceso. Se sirve con Spring Boot; no necesitas iniciar un frontend separado.

<details>
<summary><strong>Más capturas y evidencias</strong></summary>

- [Segunda pantalla: contraseña](docs/evidencias/login-contrasena.png).
- [Error y rollback desde la interfaz](docs/evidencias/pago-rollback.png).
- [Vista en móvil](docs/evidencias/bandeja-movil.png).
- [Resultados y comprobaciones conservadas](docs/evidencias/README.md).

Las capturas proceden de pruebas con datos sintéticos.

</details>

## Cómo está construido

<img src="docs/assets/arquitectura.svg" alt="Interfaz, controllers, servicios, JDBC y PostgreSQL. Neo4j es un componente independiente." width="100%">

| Componente | Implementación |
|---|---|
| **PostgreSQL** | 53 tablas de dominio/auditoría y una tabla técnica de idempotencia; PK, FK, CHECK, UNIQUE, políticas RLS, procedimientos, triggers e índices. |
| **API REST** | Java, Spring Boot, Spring MVC y JdbcTemplate. 29 recursos CRUD, 24 auditorías de consulta y operaciones comerciales transaccionales. |
| **Interfaz** | HTML, CSS y JavaScript con navegación por permisos. Credenciales en memoria durante la sesión. |
| **Neo4j** | Red vial OSM: 9.101.814 nodos `PuntoVial` y 18.338.436 relaciones dirigidas `TRAMO`, según los registros de carga. |
| **Documentación** | Entrega 2 conservada y ampliada a 26 páginas con API REST y Neo4j; fuentes editables en LaTeX. |

La base Neo4j está cargada y documentada como componente independiente. **El cálculo automático de rutas desde la API hacia Neo4j sigue pendiente.** El mapa de la interfaz es una referencia del proceso, no un editor ni motor BPMN.

<a id="empezar"></a>

## Puesta en marcha

**Requisitos:** JDK 17 o posterior —en el equipo de desarrollo se usa 21—, Maven, PostgreSQL con `unaccent` y herramientas `psql`/`createdb`.

### 1. Obtener el proyecto

```bash
git clone https://github.com/PL-Ticonsky/transporte-manincs.git
cd transporte-manincs
```

### 2. Preparar una base vacía

```bash
createdb -U postgres manints_pruebas
psql -X -U postgres -d manints_pruebas \
  -v ON_ERROR_STOP=1 -f sql/00_instalar.sql
```

El instalador ejecuta los scripts numerados y referencia los maestros originales de `SQL/`. Instala estructura, datos sintéticos, roles, RLS, funciones, procedimientos, triggers, vista e índices.

### 3. Arrancar la API y la interfaz

```bash
export TRANSPORTE_DB_URL='jdbc:postgresql://127.0.0.1:5432/manints_pruebas?currentSchema=public'
cd API
mvn spring-boot:run
```

Abre **http://127.0.0.1:8080/**. Cada petición usa la cuenta PostgreSQL de la cédula autenticada; no se configura una contraseña global de administración en el aplicativo.

<details>
<summary><strong>IntelliJ, conexión a transporte y opciones de arranque</strong></summary>

- **IntelliJ:** abrir `API/pom.xml` como proyecto Maven, sincronizar, seleccionar JDK 21 y ejecutar `TransporteManintsApplication.main()`.
- **Conexión predeterminada:** `transporte`, esquema `public`, puerto PostgreSQL `5432`. Una variable `TRANSPORTE_DB_URL` permite seleccionar otra base.
- **Arranque local alternativo:** `python3 API/ejecutar.py`, con JDK y las dependencias del POM ya preparadas en `~/.m2`.
- **Servicio Linux opcional:** `python3 API/instalar_servicio.py`. Configura un servicio de usuario para la conexión local a `transporte`.
- **Puerto web:** `PORT`, predeterminado `8080`; dirección de escucha: `TRANSPORTE_BIND`, predeterminada `127.0.0.1`.
- **Actualización de una base existente:** respaldar y revisar `sql/20_actualizar_existente.sql`. El instalador `00_instalar.sql` es para bases vacías y no debe ejecutarse sobre datos que se quieran conservar.
- **Acceso remoto:** configurar HTTPS para transportar las credenciales.

</details>

### Cuentas de demostración

La contraseña de las cuentas **sintéticas de prueba** es `123`.

| Perfil | Cédula |
|---|---|
| Gerente | `1000000004` |
| Analista | `1000000002` |
| Administrador | `1000000003` |
| Conductor | `1000000005` |
| Propietario | `1000000010` |
| Sudo, consulta global | `1000000001` |

[Consultar todas las cuentas y sus estados →](API/GUIA_PRUEBAS.md)

## Probar el caso principal

**RF-03 · Confirmar pago:** guarda el pago realizado, cambia la cotización a pagada y registra su auditoría dentro de una sola transacción. Si falla un paso, se revierten los cambios.

Para ensayar con una copia independiente y casos preparados de éxito y fallo intermedio:

```bash
# Desde la raíz del repositorio
python3 API/tests/demostracion.py
```

Espera el mensaje `DEMO DISPONIBLE` y abre **http://127.0.0.1:18094/**. La terminal imprime los números de cotización para éxito y rollback. Ingresa como gerente, ve a **Operaciones → Confirmar pago** y utiliza esos números.

| Entorno | Aplicación | PostgreSQL |
|---|---|---|
| Aplicativo habitual | `8080` | La base configurada; `transporte:5432` por defecto. |
| Demostración aislada | `18094` | `backend_prueba:55450`, en un clúster temporal. |

Deja la terminal abierta durante la demostración y termina con **Ctrl+C**. La restricción de fallo se prepara solo en la copia temporal.

**[Guía paso a paso: usuario → pantalla → datos → resultado → código](API/GUIA_DEMOSTRACION.md)**

## API en pocas rutas

| Método | Endpoint | Qué hace |
|---|---|---|
| `GET` | `/api/sesion` | Identidad y roles autenticados. |
| `GET` | `/api/catalogo` | Recursos y permisos efectivos. |
| `GET` | `/api/operaciones` | Procedimientos y reportes autorizados. |
| `POST` | `/operaciones/solicitudes` | Registrar solicitud mediante procedimiento. |
| `POST` | `/operaciones/cotizaciones` | Cotizar y actualizar la solicitud. |
| `POST` | `/operaciones/confirmar-pago` | Confirmar pago de forma atómica. |
| `GET` | `/reportes/rutas` | Rutas y número de segmentos: subconsulta. |
| `GET` | `/reportes/disponibilidad` | Consulta de la vista con JOINs. |

Hay **202 combinaciones de método y ruta**. Los recursos principales tienen GET de lista/detalle, POST, PUT y DELETE; las auditorías solo GET. Todas las rutas de datos requieren autenticación y siguen sujetas a GRANT/RLS.

[Inventario de recursos y detalles del backend →](API/README.md)

## Pruebas y evidencia

```bash
# Preparar dependencias una vez, desde API/
mvn dependency:go-offline

# Ejecutar desde la raíz
python3 API/tests/integracion.py

# Añadir navegador si Playwright y Chromium están preparados
python3 API/tests/integracion.py --interfaz
```

La suite crea su propio clúster PostgreSQL, instala los SQL, comprueba la API y detiene sus procesos al finalizar. **No ejecuta las pruebas de escritura sobre `transporte`.**

La ejecución documentada del 1 de diciembre de 2026 conserva **136 comprobaciones HTTP/SQL correctas**, siete grupos de comprobaciones de navegador y cero errores JavaScript. Incluye autenticación, RLS, procedimientos, BEFORE/AFTER, concurrencia, idempotencia, cálculos y rollback.

[Resultados JSON y capturas](docs/evidencias/) · [Diseño transaccional](docs/TRANSACCION.md) · [Matriz de requisitos](docs/REQUISITOS.md)

La insignia de evidencia resume esa ejecución conservada. Para comprobar el estado de otra versión, ejecuta la suite con los comandos anteriores.

## Documentación de la entrega

| Para consultar | Documento |
|---|---|
| **Entrega final ampliada · 26 páginas** | [PDF con la Entrega 2, API REST y Neo4j](docs/entrega-final/EntregaFinal_Ampliada.pdf) |
| **Editar o recompilar el informe** | [Paquete LaTeX completo](docs/entrega-final/Entrega2_Ampliada_LaTeX.zip) · [Fuente principal](docs/entrega-final/EntregaFinal_Ampliada.tex) |
| **Modelo ER del autor** | [Imagen original en alta resolución](docs/entrega-final/figuras/diagrama_er_original.png) |
| **Diccionario relacional** | [Tablas, columnas y restricciones](docs/MODELO.md) |
| **Preparar la demostración** | [Guía de pruebas y rutas del código](API/GUIA_DEMOSTRACION.md) |
| **Comprender la red vial** | [Dataset, carga y consultas Neo4j](NOSQL/README.md) |
| **Preparar la sustentación** | [Guion y preguntas](docs/SUSTENTACION.md) |

[Explorar el índice de documentación →](docs/README.md)

## Estructura del repositorio

```text
transporte-manincs/
├── API/                       Backend, interfaz y pruebas
│   ├── src/main/java/         Controllers, servicios y repositorios
│   ├── src/main/resources/    Configuración e interfaz web
│   └── tests/                 Integración y demostración aislada
├── SQL/                       Scripts maestros del proyecto
├── sql/                       Instalación numerada y actualización existente
├── NOSQL/                     Conversor OSM, Cypher e informes de Neo4j
├── docs/
│   ├── entrega-final/         PDF, LaTeX, figuras y referencias
│   ├── evidencias/            Resultados de ejecución y capturas
│   └── assets/                Identidad visual del repositorio
└── Documentacion Transporte Manints/
                               Documentación técnica de Obsidian
```

---

**Josué Urrego López** · Código **20222020131**<br>
Universidad Distrital Francisco José de Caldas · Ingeniería de Sistemas<br>
Bases de Datos Avanzadas · Docente René Alejandro Lobo Quintero

Datos viales © colaboradores de [OpenStreetMap](https://www.openstreetmap.org/copyright), bajo ODbL. Los datos masivos y las credenciales locales se mantienen fuera de Git.
