-- Ejecutar las sentencias una por una despues de 01, 02 y 03.
-- Las sentencias marcadas FALLA ESPERADA deben producir ERROR y continuar.

-- Estado inicial: 20 solicitudes, 10 cotizaciones, 8 pagos.
SELECT (SELECT count(*) FROM solicitud) AS solicitudes,
       (SELECT count(*) FROM cotizacion_solicitud) AS cotizaciones,
       (SELECT count(*) FROM pago_proveedor) AS pagos;

-- RF-01: alta de solicitud. La secuencia sincronizada produce id 21.
CALL sp_registrar_solicitud(1,5,1,1250,'Cajas de conservas para Medellin',
                           '2026-12-01 08:00-05','2026-12-03 18:00-05');
SELECT id_solicitud,estado_solicitud,peso_carga_kg FROM solicitud
WHERE descripcion_mercancia='Cajas de conservas para Medellin';

-- RF-02: cotizacion de la solicitud 21, total = 2.5 * 1250 * 420.
CALL sp_crear_cotizacion(21,'1000000002',2.5,420,12);
SELECT id_cotizacion,id_solicitud,valor_total,estado_cotizacion
FROM cotizacion_solicitud WHERE id_solicitud=21;
SELECT id_registro,operacion FROM audit_cotizacion_solicitud
WHERE id_registro='11' AND operacion='INSERT';

-- RF-03: pago 7 estaba pendiente y cotizacion 7 aceptada.
SELECT p.id_pago_proveedor,p.estado_pago,c.estado_cotizacion
FROM pago_proveedor p JOIN cotizacion_solicitud c USING (id_cotizacion)
WHERE p.id_cotizacion=7;
CALL sp_confirmar_pago(7,'900000001-1');
SELECT p.id_pago_proveedor,p.estado_pago,c.estado_cotizacion
FROM pago_proveedor p JOIN cotizacion_solicitud c USING (id_cotizacion)
WHERE p.id_cotizacion=7;

-- Restriccion CHECK RN-01: FALLA ESPERADA.
INSERT INTO solicitud(id_bodega_origen,id_municipio_destino,id_tipo_carga,
                      peso_carga_kg,descripcion_mercancia)
VALUES(1,5,1,-5,'Aceite vegetal para Medellin');

-- Llave foranea: FALLA ESPERADA.
INSERT INTO solicitud(id_bodega_origen,id_municipio_destino,id_tipo_carga,
                      peso_carga_kg,descripcion_mercancia)
VALUES(999999,5,1,750,'Aceite vegetal para Medellin');

-- UNIQUE RN-05: FALLA ESPERADA.
INSERT INTO tipo_carga(codigo_carga,descripcion,requiere_refrigeracion,precio_kg_km,activo)
VALUES('SEC','Carga seca repetida',false,1.8,true);

-- Procedimiento RF-01: FALLA ESPERADA por regla de negocio.
CALL sp_registrar_solicitud(1,5,1,-1,'Mercancia invalida',NULL,NULL);

-- Procedimiento RF-02: FALLA ESPERADA por solicitud inexistente.
CALL sp_crear_cotizacion(999999,'1000000002',2.5,420,12);

-- Procedimiento RF-03: FALLA ESPERADA por segunda confirmacion.
CALL sp_confirmar_pago(7,'900000001-1');

-- Trigger BEFORE RN-07: analista 1000000018 existe, pero esta inactivo.
-- FALLA ESPERADA. El estado de la solicitud 20 sigue pendiente.
INSERT INTO cotizacion_solicitud(id_solicitud,cedula_analista,tarifa_kg_km,
   peso_cotizado_kg,distancia_estimada_km,valor_total,estado_cotizacion)
VALUES(20,'1000000018',2.5,1000,100,250000,'pendiente');

-- Confirmar que los errores anteriores no dejaron esas filas.
SELECT count(*) AS solicitudes_peso_negativo FROM solicitud WHERE peso_carga_kg < 0;
SELECT count(*) AS cotizaciones_analista_inactivo FROM cotizacion_solicitud
WHERE cedula_analista='1000000018';

-- RF-03: fallo artificial DESPUES de actualizar el pago 8. La restriccion
-- temporal impide pasar cotizacion 8 a pagada; ROLLBACK deshace tambien
-- el UPDATE anterior sobre pago_proveedor. Ejecutar estas cinco sentencias
-- en la misma sesion. La restriccion temporal desaparece con ROLLBACK.
SELECT p.id_pago_proveedor,p.estado_pago,c.estado_cotizacion
FROM pago_proveedor p JOIN cotizacion_solicitud c USING (id_cotizacion)
WHERE p.id_cotizacion=8;
BEGIN;
ALTER TABLE cotizacion_solicitud ADD CONSTRAINT prueba_rollback_pago8
  CHECK (id_cotizacion <> 8 OR estado_cotizacion <> 'pagada') NOT VALID;
-- FALLA ESPERADA a mitad del procedimiento.
CALL sp_confirmar_pago(8,'900000003-1');
ROLLBACK;
SELECT p.id_pago_proveedor,p.estado_pago,c.estado_cotizacion
FROM pago_proveedor p JOIN cotizacion_solicitud c USING (id_cotizacion)
WHERE p.id_cotizacion=8;
