-- Índices para consultas reales; ejecutar después del DDL.
BEGIN;
-- Las cotizaciones se buscan por solicitud en el flujo comercial y las FK.
-- La PK de cotización no cubre esta columna de referencia.
CREATE INDEX IF NOT EXISTS ix_cotizacion_solicitud_id_solicitud ON public.cotizacion_solicitud(id_solicitud);
-- Las bandejas RLS del conductor y la detección de ocupación filtran por conductor.
-- Añadir fecha_inicio permite acotar intervalos de viajes del mismo conductor.
CREATE INDEX IF NOT EXISTS ix_manifiesto_conductor_inicio ON public.manifiesto(cedula_conductor,fecha_inicio);
-- Las políticas del propietario consultan sus equipos por cédula, no por placa.
CREATE INDEX IF NOT EXISTS ix_tractocamion_propietario ON public.tractocamion(cedula_propietario);
COMMIT;
