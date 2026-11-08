Script para cuando se quiera limpiar completamtente la base de datos 

```sql
BEGIN;

  

TRUNCATE TABLE

usuario,

telefono,

sudo,

analista,

admin,

gerente,

conductor,

propietario,

gestor_rutas,

multa,

departamento,

municipio,

proveedor,

bodega,

tractocamion,

semirremolque,

salario_base,

arriendo_tractocamion,

arriendo_semirremolque,

tipo_carga,

solicitud,

cotizacion_solicitud,

pago_proveedor,

manifiesto,

ruta,

ruta_segmento,

liquidacion_conductor,

liquidacion_tractocamion,

liquidacion_semirremolque,

audit_usuario,

audit_multa,

audit_telefono,

audit_sudo,

audit_analista,

audit_admin,

audit_gerente,

audit_conductor,

audit_propietario,

audit_gestor_rutas,

audit_proveedor,

audit_bodega,

audit_cotizacion_solicitud,

audit_ruta,

audit_tipo_carga,

audit_salario_base,

audit_tractocamion,

audit_semirremolque,

audit_arriendo_tractocamion,

audit_arriendo_semirremolque,

audit_manifiesto,

audit_liquidacion_conductor,

audit_liquidacion_tractocamion,

audit_liquidacion_semirremolque

  

RESTART IDENTITY;

  

COMMIT;
```