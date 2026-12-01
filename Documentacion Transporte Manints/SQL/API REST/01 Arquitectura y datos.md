# Arquitectura y datos

Controller → TransporteService → Repository → PostgreSQL, con JdbcTemplate, SQL parametrizado y mapeo explícito. Están implementados 29 recursos CRUD y 24 auditorías de consulta; ya no son stubs. La interfaz activa es API/src/main/resources/static, servida por Spring. El prototipo React queda separado.

La base predeterminada es transporte, esquema public; cada petición conecta con la cédula y contraseña de su usuario PostgreSQL. Para pruebas se usa exclusivamente otra URL y un clúster temporal. No hay inicialización destructiva al arrancar.

Tres casos de uso de la entrega 2 llaman procedimientos. Manifiestos y liquidaciones mantienen las reglas complejas en Java. OperacionTransaccional delimita SERIALIZABLE e incluye auditoría e idempotencia. La documentación completa vigente está en API/README.md, docs/PROYECTO_FINAL.md y docs/TRANSACCION.md.
