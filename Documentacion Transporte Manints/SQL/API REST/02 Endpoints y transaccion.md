# Endpoints y transacción

El inventario completo está en API/README.md y API/GUIA_PRUEBAS.md. Además del CRUD hay GET /api/operaciones, POST /operaciones/solicitudes, POST /operaciones/cotizaciones, POST /operaciones/confirmar-pago, GET /reportes/rutas y GET /reportes/disponibilidad.

El caso principal es RF-03 confirmar pago: CALL parametrizado dentro de @Transactional, bloqueo de cotización/proveedor/pago, escritura de pago y estado pagada junto con auditoría. La interfaz Operaciones permite ejecutarlo. docs/TRANSACCION.md contiene el diseño y la evidencia antes/después. El alta solicitud + cotización se conserva como operación atómica adicional.

Errores de negocio 400, permisos 403, no visible 404, restricciones/conflictos 409. Se comunica el mensaje controlado de RAISE EXCEPTION sin exponer contexto SQL.
