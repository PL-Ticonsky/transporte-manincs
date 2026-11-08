-- TransporteManintz | Eliminacion de las 53 tablas definidas en el DDL oficial

-- ATENCION: elimina permanentemente tablas y registros.

-- CASCADE elimina tambien dependencias (por ejemplo, claves foraneas y vistas dependientes).

-- Ejecutar en DBeaver conectado a la base de datos y esquema correctos.

-- Nombres sin esquema, igual que en el DDL original: se usa el search_path actual.

BEGIN;

  

DROP TABLE IF EXISTS audit_liquidacion_semirremolque CASCADE;

DROP TABLE IF EXISTS audit_liquidacion_tractocamion CASCADE;

DROP TABLE IF EXISTS audit_liquidacion_conductor CASCADE;

DROP TABLE IF EXISTS audit_manifiesto CASCADE;

DROP TABLE IF EXISTS audit_arriendo_semirremolque CASCADE;

DROP TABLE IF EXISTS audit_arriendo_tractocamion CASCADE;

DROP TABLE IF EXISTS audit_semirremolque CASCADE;

DROP TABLE IF EXISTS audit_tractocamion CASCADE;

DROP TABLE IF EXISTS audit_salario_base CASCADE;

DROP TABLE IF EXISTS audit_tipo_carga CASCADE;

DROP TABLE IF EXISTS audit_ruta CASCADE;

DROP TABLE IF EXISTS audit_cotizacion_solicitud CASCADE;

DROP TABLE IF EXISTS audit_bodega CASCADE;

DROP TABLE IF EXISTS audit_proveedor CASCADE;

DROP TABLE IF EXISTS audit_gestor_rutas CASCADE;

DROP TABLE IF EXISTS audit_propietario CASCADE;

DROP TABLE IF EXISTS audit_conductor CASCADE;

DROP TABLE IF EXISTS audit_gerente CASCADE;

DROP TABLE IF EXISTS audit_admin CASCADE;

DROP TABLE IF EXISTS audit_analista CASCADE;

DROP TABLE IF EXISTS audit_sudo CASCADE;

DROP TABLE IF EXISTS audit_telefono CASCADE;

DROP TABLE IF EXISTS audit_multa CASCADE;

DROP TABLE IF EXISTS audit_usuario CASCADE;

DROP TABLE IF EXISTS liquidacion_semirremolque CASCADE;

DROP TABLE IF EXISTS liquidacion_tractocamion CASCADE;

DROP TABLE IF EXISTS liquidacion_conductor CASCADE;

DROP TABLE IF EXISTS ruta_segmento CASCADE;

DROP TABLE IF EXISTS ruta CASCADE;

DROP TABLE IF EXISTS manifiesto CASCADE;

DROP TABLE IF EXISTS pago_proveedor CASCADE;

DROP TABLE IF EXISTS cotizacion_solicitud CASCADE;

DROP TABLE IF EXISTS solicitud CASCADE;

DROP TABLE IF EXISTS tipo_carga CASCADE;

DROP TABLE IF EXISTS arriendo_semirremolque CASCADE;

DROP TABLE IF EXISTS arriendo_tractocamion CASCADE;

DROP TABLE IF EXISTS salario_base CASCADE;

DROP TABLE IF EXISTS semirremolque CASCADE;

DROP TABLE IF EXISTS tractocamion CASCADE;

DROP TABLE IF EXISTS bodega CASCADE;

DROP TABLE IF EXISTS proveedor CASCADE;

DROP TABLE IF EXISTS municipio CASCADE;

DROP TABLE IF EXISTS departamento CASCADE;

DROP TABLE IF EXISTS multa CASCADE;

DROP TABLE IF EXISTS gestor_rutas CASCADE;

DROP TABLE IF EXISTS propietario CASCADE;

DROP TABLE IF EXISTS conductor CASCADE;

DROP TABLE IF EXISTS gerente CASCADE;

DROP TABLE IF EXISTS admin CASCADE;

DROP TABLE IF EXISTS analista CASCADE;

DROP TABLE IF EXISTS sudo CASCADE;

DROP TABLE IF EXISTS telefono CASCADE;

DROP TABLE IF EXISTS usuario CASCADE;

  

COMMIT;
