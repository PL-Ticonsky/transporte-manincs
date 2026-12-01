# Matriz de requisitos finales

| Requisito | Implementación | Evidencia reproducible |
|---|---|---|
| R1: 10+ tablas y restricciones | SQL/DDL/2. DDL.sql, 53 tablas + api_idempotencia técnica | Instalación sql/00_instalar.sql en vacío; esquema.json |
| R2: CRUD | 29 controllers y repositorios operativos, 24 auditorías GET | Recursos, errores 404/409 y HTTP 200/201/204 en resultados-http.json |
| R3: tres procedimientos, dos usados | sp_registrar_solicitud, sp_crear_cotizacion y sp_confirmar_pago; ProcedimientosRepository hace tres CALL | RF01/RF02/RF03 en requisitos.py y formularios de navegador |
| R4: BEFORE rechaza, AFTER otra tabla | trg_validar_analista_activo y auditoría de cotización | BEFORE rechaza analista inactivo desde HTTP; AFTER conserva actor |
| R5: subconsulta | GET /reportes/rutas cuenta segmentos con SELECT correlacionado | Prueba Subconsulta desde GET; SQL/FUNCIONES ALMACENADAS/4. Consultas demostracion.sql |
| R6: vista JOIN | GET /reportes/disponibilidad consulta disponibilidad_manifiestos | Vista JOIN desde GET; prueba 403 de conductor |
| R7: dos índices comentados | SQL/DDL/3. Indices de consulta.sql, tres índices explícitos | Catálogo pg_indexes comprobado en requisitos.py |
| R8: principal atómico | RF-03 confirmar pago, @Transactional y CALL sin COMMIT interno | rollback-pago.json, dos cuentas concurrentes, idempotencia y rollback desde interfaz |
| R9: interfaz usa API | Operaciones, bandejas, CRUD y errores del servidor | Capturas y resultado-interfaz.json |

## Documentación y entrega

PROYECTO_FINAL.md y su PDF de nueve páginas reúnen descripción, quince casos de uso, caso principal, modelo y pruebas. El ER completo es SVG/PDF generado desde el catálogo; MODELO.md detalla sus columnas y restricciones. README raíz enumera más de ocho funcionalidades, instalación, endpoints e integrante único. sql/ contiene entradas numeradas que conservan los maestros originales.

Los commits conservan autores y fechas reales. Josué Urrego López es el único integrante declarado. La rúbrica indica equipos de 2–5 y exige diez commits entre publicación y entrega; la publicación del enunciado no trae una fecha que permita certificar ese intervalo automáticamente. No se modifica ni inventa historial para aparentar cumplimiento.
