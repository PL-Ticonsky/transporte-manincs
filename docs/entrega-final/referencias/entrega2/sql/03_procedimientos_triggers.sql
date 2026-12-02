-- Entrega 2: ejecutar despues de 01_create.sql y 02_datos.sql.
-- Las rutinas son evidencia academica de logica en PostgreSQL. La API Spring
-- Boot actual usa JdbcTemplate y no invoca estos procedimientos.
BEGIN;

-- RN-07: un analista desactivado no puede emitir ni modificar cotizaciones.
CREATE OR REPLACE FUNCTION fn_validar_analista_activo()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM analista a JOIN usuario u ON u.cedula=a.cedula
    WHERE a.cedula=NEW.cedula_analista AND u.activo IS TRUE
  ) THEN
    RAISE EXCEPTION 'El analista % no existe o esta inactivo', NEW.cedula_analista;
  END IF;
  RETURN NEW;
END;
$$;
CREATE TRIGGER trg_validar_analista_activo
BEFORE INSERT OR UPDATE OF cedula_analista ON cotizacion_solicitud
FOR EACH ROW EXECUTE FUNCTION fn_validar_analista_activo();

-- RN-08: guardar el cambio de cotizacion en una tabla distinta.
CREATE OR REPLACE FUNCTION fn_auditar_cotizacion()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  INSERT INTO audit_cotizacion_solicitud
    (id_registro,operacion,fecha_operacion,datos_anteriores,datos_nuevos)
  VALUES (NEW.id_cotizacion::text,TG_OP,clock_timestamp(),
          CASE WHEN TG_OP='UPDATE' THEN to_jsonb(OLD) END,to_jsonb(NEW));
  RETURN NULL;
END;
$$;
CREATE TRIGGER trg_auditar_cotizacion
AFTER INSERT OR UPDATE ON cotizacion_solicitud
FOR EACH ROW EXECUTE FUNCTION fn_auditar_cotizacion();

-- RF-01: registrar una solicitud validando referencias y fechas.
CREATE OR REPLACE PROCEDURE sp_registrar_solicitud(
  p_bodega integer, p_municipio integer, p_tipo_carga integer,
  p_peso numeric, p_descripcion text, p_recoleccion timestamptz,
  p_entrega timestamptz)
LANGUAGE plpgsql AS $$
DECLARE v_activa boolean; v_tipo_activo boolean;
BEGIN
  IF p_peso IS NULL OR p_peso <= 0 THEN
    RAISE EXCEPTION 'El peso debe ser mayor que cero';
  END IF;
  IF p_descripcion IS NULL OR btrim(p_descripcion)='' THEN
    RAISE EXCEPTION 'La mercancia requiere descripcion';
  END IF;
  IF p_recoleccion IS NOT NULL AND p_entrega IS NOT NULL
     AND p_entrega < p_recoleccion THEN
    RAISE EXCEPTION 'La entrega no puede preceder a la recoleccion';
  END IF;
  SELECT activa INTO v_activa FROM bodega WHERE id_bodega=p_bodega FOR SHARE;
  IF NOT FOUND THEN RAISE EXCEPTION 'La bodega % no existe', p_bodega; END IF;
  IF v_activa IS DISTINCT FROM TRUE THEN
    RAISE EXCEPTION 'La bodega % esta inactiva', p_bodega;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM municipio WHERE id_municipio=p_municipio) THEN
    RAISE EXCEPTION 'El municipio % no existe', p_municipio;
  END IF;
  SELECT activo INTO v_tipo_activo FROM tipo_carga WHERE id_tipo_carga=p_tipo_carga;
  IF NOT FOUND THEN RAISE EXCEPTION 'El tipo de carga % no existe', p_tipo_carga; END IF;
  IF v_tipo_activo IS DISTINCT FROM TRUE THEN
    RAISE EXCEPTION 'El tipo de carga % esta inactivo', p_tipo_carga;
  END IF;
  INSERT INTO solicitud(id_bodega_origen,id_municipio_destino,id_tipo_carga,
                        peso_carga_kg,descripcion_mercancia,
                        fecha_recoleccion_solicitada,fecha_entrega_estimada)
  VALUES (p_bodega,p_municipio,p_tipo_carga,p_peso,p_descripcion,
          p_recoleccion,p_entrega);
END;
$$;

-- RF-02: cotizar una solicitud pendiente con analista habilitado.
CREATE OR REPLACE PROCEDURE sp_crear_cotizacion(
  p_solicitud integer, p_analista varchar(10), p_tarifa numeric,
  p_distancia numeric, p_duracion numeric)
LANGUAGE plpgsql AS $$
DECLARE v_estado text; v_peso numeric;
BEGIN
  IF p_tarifa IS NULL OR p_tarifa <= 0 OR p_distancia IS NULL OR p_distancia <= 0 THEN
    RAISE EXCEPTION 'Tarifa y distancia deben ser mayores que cero';
  END IF;
  SELECT estado_solicitud,peso_carga_kg INTO v_estado,v_peso
  FROM solicitud WHERE id_solicitud=p_solicitud FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'La solicitud % no existe', p_solicitud; END IF;
  IF lower(v_estado) <> 'pendiente' THEN
    RAISE EXCEPTION 'La solicitud % no esta pendiente', p_solicitud;
  END IF;
  IF NOT EXISTS (
    SELECT 1 FROM analista a JOIN usuario u ON u.cedula=a.cedula
    WHERE a.cedula=p_analista AND u.activo IS TRUE) THEN
    RAISE EXCEPTION 'El analista % no existe o esta inactivo', p_analista;
  END IF;
  INSERT INTO cotizacion_solicitud
    (id_solicitud,cedula_analista,tarifa_kg_km,peso_cotizado_kg,
     distancia_estimada_km,duracion_estimada_horas,valor_total,estado_cotizacion)
  VALUES (p_solicitud,p_analista,p_tarifa,v_peso,p_distancia,p_duracion,
          p_tarifa*v_peso*p_distancia,'pendiente');
  UPDATE solicitud SET estado_solicitud='cotizada' WHERE id_solicitud=p_solicitud;
END;
$$;

-- RF-03: confirmar un pago una sola vez. El bloqueo serializa llamadas a
-- la misma cotizacion, y UNIQUE(id_cotizacion) es una segunda defensa.
CREATE OR REPLACE PROCEDURE sp_confirmar_pago(
  p_cotizacion integer, p_proveedor text)
LANGUAGE plpgsql AS $$
DECLARE v_estado text; v_pago integer; v_estado_pago text; v_activo boolean;
BEGIN
  SELECT estado_cotizacion INTO v_estado FROM cotizacion_solicitud
  WHERE id_cotizacion=p_cotizacion FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'La cotizacion % no existe', p_cotizacion; END IF;
  IF v_estado <> 'aceptada' THEN
    RAISE EXCEPTION 'La cotizacion % no esta aceptada', p_cotizacion;
  END IF;
  SELECT activo INTO v_activo FROM proveedor WHERE nit=p_proveedor FOR SHARE;
  IF NOT FOUND THEN RAISE EXCEPTION 'El proveedor % no existe', p_proveedor; END IF;
  IF v_activo IS DISTINCT FROM TRUE THEN
    RAISE EXCEPTION 'El proveedor % esta inactivo', p_proveedor;
  END IF;
  SELECT id_pago_proveedor,estado_pago INTO v_pago,v_estado_pago
  FROM pago_proveedor WHERE id_cotizacion=p_cotizacion FOR UPDATE;
  IF FOUND THEN
    IF v_estado_pago='realizado' THEN
      RAISE EXCEPTION 'La cotizacion % ya fue pagada', p_cotizacion;
    END IF;
    UPDATE pago_proveedor SET estado_pago='realizado',fecha_pago=clock_timestamp(),
      nit_proveedor=p_proveedor WHERE id_pago_proveedor=v_pago;
  ELSE
    INSERT INTO pago_proveedor(id_cotizacion,nit_proveedor,estado_pago,fecha_pago)
    VALUES(p_cotizacion,p_proveedor,'realizado',clock_timestamp());
  END IF;
  UPDATE cotizacion_solicitud SET estado_cotizacion='pagada'
  WHERE id_cotizacion=p_cotizacion;
END;
$$;
COMMIT;
