-- RF-01, RF-02 y RF-03. Instalar después de roles, RLS, auditoría y soporte backend.
-- Las reglas de manifiestos y liquidaciones continúan en Java/JdbcTemplate.
BEGIN;

-- Permiso técnico limitado: no es un usuario de aplicación ni tiene miembros.
DO $$ BEGIN
 IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname='transporte_operador') THEN
  CREATE ROLE transporte_operador NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOBYPASSRLS;
 END IF;
 IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname='transporte_operador'
    AND (rolcanlogin OR rolsuper OR rolcreatedb OR rolcreaterole OR rolinherit OR rolbypassrls OR rolreplication))
 OR EXISTS (SELECT 1 FROM pg_auth_members WHERE roleid='transporte_operador'::regrole OR member='transporte_operador'::regrole) THEN
  RAISE EXCEPTION 'transporte_operador debe ser un rol tecnico aislado sin LOGIN ni miembros';
 END IF;
END $$;
GRANT USAGE ON SCHEMA public TO transporte_operador;
-- Catálogos geográficos de lectura para seleccionar destinos desde la aplicación.
GRANT SELECT ON public.municipio,public.departamento TO usuario,sudo;
-- PostgreSQL exige UPDATE para FOR SHARE; el rol técnico solo lo usa para bloquear.
GRANT UPDATE (activo) ON public.proveedor TO transporte_operador;
DROP POLICY IF EXISTS rls_operador_proveedor_update ON public.proveedor;
CREATE POLICY rls_operador_proveedor_update ON public.proveedor FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);
GRANT SELECT (cedula,activo) ON public.usuario TO transporte_operador;
GRANT SELECT ON public.analista, public.solicitud, public.cotizacion_solicitud,
 public.pago_proveedor, public.bodega, public.proveedor, public.tipo_carga, public.municipio TO transporte_operador;
GRANT INSERT ON public.cotizacion_solicitud,public.pago_proveedor TO transporte_operador;
GRANT UPDATE (estado_solicitud) ON public.solicitud TO transporte_operador;
GRANT UPDATE (estado_cotizacion) ON public.cotizacion_solicitud TO transporte_operador;
GRANT UPDATE (estado_pago,fecha_pago,nit_proveedor) ON public.pago_proveedor TO transporte_operador;
GRANT USAGE,SELECT ON SEQUENCE public.cotizacion_solicitud_id_cotizacion_seq,
 public.pago_proveedor_id_pago_proveedor_seq TO transporte_operador;
-- Las capacidades técnicas solo se alcanzan desde rutinas con identidad comprobada.
DO $$ DECLARE t text; BEGIN
 FOREACH t IN ARRAY ARRAY['usuario','analista','solicitud','cotizacion_solicitud','pago_proveedor','bodega','proveedor','tipo_carga','municipio'] LOOP
  EXECUTE format('DROP POLICY IF EXISTS rls_operador_select ON public.%I',t);
  EXECUTE format('CREATE POLICY rls_operador_select ON public.%I FOR SELECT TO transporte_operador USING (true)',t);
 END LOOP;
END $$;
DROP POLICY IF EXISTS rls_operador_solicitud_update ON public.solicitud;
CREATE POLICY rls_operador_solicitud_update ON public.solicitud FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_cotizacion_insert ON public.cotizacion_solicitud;
CREATE POLICY rls_operador_cotizacion_insert ON public.cotizacion_solicitud FOR INSERT TO transporte_operador WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_cotizacion_update ON public.cotizacion_solicitud;
CREATE POLICY rls_operador_cotizacion_update ON public.cotizacion_solicitud FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_pago_insert ON public.pago_proveedor;
CREATE POLICY rls_operador_pago_insert ON public.pago_proveedor FOR INSERT TO transporte_operador WITH CHECK (true);
DROP POLICY IF EXISTS rls_operador_pago_update ON public.pago_proveedor;
CREATE POLICY rls_operador_pago_update ON public.pago_proveedor FOR UPDATE TO transporte_operador USING (true) WITH CHECK (true);

-- Migración aditiva de estado para el cierre comercial de RF-03.
ALTER TABLE public.cotizacion_solicitud DROP CONSTRAINT IF EXISTS ck_cotizacion_solicitud_estado_cotizacion;
ALTER TABLE public.cotizacion_solicitud ADD CONSTRAINT ck_cotizacion_solicitud_estado_cotizacion
 CHECK (estado_cotizacion IS NULL OR lower(btrim(estado_cotizacion)) IN ('pendiente','emitida','aceptada','rechazada','vencida','cancelada','pagada'));

-- RN-07. BEFORE rechaza el INSERT o cambio de analista si su ficha está inactiva.
-- Subconsulta EXISTS: comprueba especialización y actividad en un único predicado.
-- El definer NOLOGIN únicamente permite leer esas fichas; no altera la operación.
CREATE OR REPLACE FUNCTION public.fn_validar_analista_activo()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM public.analista a JOIN public.usuario u USING(cedula)
                WHERE a.cedula=NEW.cedula_analista AND u.activo IS TRUE) THEN
  RAISE EXCEPTION USING ERRCODE='P0001', MESSAGE='El analista no existe o esta inactivo';
 END IF;
 RETURN NEW;
END $$;
ALTER FUNCTION public.fn_validar_analista_activo() OWNER TO transporte_operador;
REVOKE ALL ON FUNCTION public.fn_validar_analista_activo() FROM PUBLIC;
DROP TRIGGER IF EXISTS trg_validar_analista_activo ON public.cotizacion_solicitud;
CREATE TRIGGER trg_validar_analista_activo BEFORE INSERT OR UPDATE OF cedula_analista
ON public.cotizacion_solicitud FOR EACH ROW EXECUTE FUNCTION public.fn_validar_analista_activo();

-- RF-01. Conserva los permisos y RLS del gerente (SECURITY INVOKER).
-- Valida datos de entrada y referencias visibles antes del INSERT.
-- INOUT entrega el identificador generado a JdbcTemplate sin buscar por contenido.
CREATE OR REPLACE PROCEDURE public.sp_registrar_solicitud(
 p_bodega integer,p_municipio integer,p_tipo_carga integer,p_peso numeric,
 p_descripcion text,p_recoleccion timestamptz,p_entrega timestamptz,INOUT p_id integer)
LANGUAGE plpgsql SECURITY INVOKER SET search_path=pg_catalog,public AS $$
BEGIN
 IF p_peso IS NULL OR p_peso<=0 THEN RAISE EXCEPTION 'El peso debe ser mayor que cero'; END IF;
 IF nullif(btrim(p_descripcion),'') IS NULL THEN RAISE EXCEPTION 'La mercancia requiere descripcion'; END IF;
 IF p_entrega<p_recoleccion THEN RAISE EXCEPTION 'La entrega no puede preceder a la recoleccion'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.bodega b JOIN public.proveedor p ON p.nit=b.nit_proveedor
   WHERE b.id_bodega=p_bodega AND b.activa IS TRUE AND p.activo IS TRUE) THEN
  RAISE EXCEPTION 'La bodega o su proveedor no estan activos o disponibles'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.tipo_carga WHERE id_tipo_carga=p_tipo_carga AND activo IS TRUE) THEN
  RAISE EXCEPTION 'El tipo de carga no esta activo o disponible'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.municipio WHERE id_municipio=p_municipio) THEN RAISE EXCEPTION 'El municipio no existe'; END IF;
 INSERT INTO public.solicitud(id_bodega_origen,id_municipio_destino,id_tipo_carga,peso_carga_kg,
 descripcion_mercancia,fecha_recoleccion_solicitada,fecha_entrega_estimada,fecha_creacion,estado_solicitud)
 VALUES(p_bodega,p_municipio,p_tipo_carga,p_peso,p_descripcion,p_recoleccion,p_entrega,CURRENT_TIMESTAMP,'pendiente') RETURNING id_solicitud INTO p_id;
END $$;
REVOKE ALL ON PROCEDURE public.sp_registrar_solicitud(integer,integer,integer,numeric,text,timestamptz,timestamptz,integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE public.sp_registrar_solicitud(integer,integer,integer,numeric,text,timestamptz,timestamptz,integer) TO gerente;

-- RF-02. La identidad procede de session_user, nunca de una cédula suplantada.
-- Bloquea la solicitud antes de crear la cotización y cambiarla a cotizada.
-- El AFTER de auditoría vigente registra la cotización en la misma transacción.
CREATE OR REPLACE PROCEDURE public.sp_crear_cotizacion(
 p_solicitud integer,p_analista text,p_tarifa numeric,p_distancia numeric,p_duracion numeric,INOUT p_id integer)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $$
DECLARE v_peso numeric;v_estado text;v_tecnico boolean;
BEGIN
 SELECT rolsuper INTO v_tecnico FROM pg_catalog.pg_roles WHERE rolname=session_user;
 IF NOT v_tecnico AND (NOT pg_has_role(session_user,'analista','member') OR p_analista IS DISTINCT FROM session_user::text
   OR NOT EXISTS(SELECT 1 FROM public.usuario WHERE cedula=session_user::text AND activo IS TRUE)) THEN
  RAISE EXCEPTION USING ERRCODE='42501',MESSAGE='La cotizacion requiere un analista autenticado activo'; END IF;
 IF p_tarifa IS NULL OR p_tarifa<=0 OR p_distancia IS NULL OR p_distancia<=0 OR (p_duracion IS NOT NULL AND p_duracion<=0) THEN
  RAISE EXCEPTION 'Tarifa, distancia y duracion deben ser positivas'; END IF;
 SELECT estado_solicitud,peso_carga_kg INTO v_estado,v_peso FROM public.solicitud
 WHERE id_solicitud=p_solicitud FOR UPDATE;
 IF NOT FOUND THEN RAISE EXCEPTION USING ERRCODE='P0002',MESSAGE='La solicitud no existe'; END IF;
 IF coalesce(lower(v_estado),'')<>'pendiente' THEN RAISE EXCEPTION 'La solicitud no esta pendiente'; END IF;
 INSERT INTO public.cotizacion_solicitud(id_solicitud,cedula_analista,tarifa_kg_km,peso_cotizado_kg,
 distancia_estimada_km,duracion_estimada_horas,valor_total,fecha_cotizacion,estado_cotizacion)
 VALUES(p_solicitud,p_analista,p_tarifa,v_peso,p_distancia,p_duracion,p_tarifa*v_peso*p_distancia,CURRENT_TIMESTAMP,'pendiente')
 RETURNING id_cotizacion INTO p_id;
 UPDATE public.solicitud SET estado_solicitud='cotizada' WHERE id_solicitud=p_solicitud;
END $$;
ALTER PROCEDURE public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer) OWNER TO transporte_operador;
REVOKE ALL ON PROCEDURE public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer) TO analista;

-- RF-03 (principal). Orden de bloqueo: cotización, proveedor, pago existente.
-- El gerente solo confirma cotizaciones de su bodega; admin puede operar todas.
-- Primero guarda pago y después cambia cotización. Un fallo posterior revierte
-- ambos cambios y la auditoría; NO hay COMMIT dentro del procedimiento.
CREATE OR REPLACE PROCEDURE public.sp_confirmar_pago(p_cotizacion integer,p_proveedor text,INOUT p_id integer)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $$
DECLARE v_estado text;v_proveedor text;v_gerente text;v_pagado text;v_tecnico boolean;
BEGIN
 SELECT rolsuper INTO v_tecnico FROM pg_catalog.pg_roles WHERE rolname=session_user;
 IF NOT v_tecnico AND (NOT (pg_has_role(session_user,'gerente','member') OR pg_has_role(session_user,'admin','member'))
   OR NOT EXISTS(SELECT 1 FROM public.usuario WHERE cedula=session_user::text AND activo IS TRUE)) THEN
  RAISE EXCEPTION USING ERRCODE='42501',MESSAGE='No tienes permiso para confirmar pagos'; END IF;
 SELECT c.estado_cotizacion,b.nit_proveedor,b.cedula_gerente INTO v_estado,v_proveedor,v_gerente
 FROM public.cotizacion_solicitud c JOIN public.solicitud s USING(id_solicitud)
 JOIN public.bodega b ON b.id_bodega=s.id_bodega_origen WHERE c.id_cotizacion=p_cotizacion FOR UPDATE OF c;
 -- No revelar la existencia de cotizaciones ajenas al gerente.
 IF NOT FOUND OR (NOT v_tecnico AND NOT pg_has_role(session_user,'admin','member') AND v_gerente<>session_user::text) THEN
  RAISE EXCEPTION USING ERRCODE='P0002',MESSAGE='La cotizacion no existe o no esta disponible para tu usuario'; END IF;
 IF lower(coalesce(v_estado,''))<>'aceptada' THEN RAISE EXCEPTION 'La cotizacion no esta aceptada o ya fue pagada'; END IF;
 IF p_proveedor IS NOT NULL AND p_proveedor<>v_proveedor THEN RAISE EXCEPTION 'El proveedor no corresponde a la cotizacion'; END IF;
 PERFORM 1 FROM public.proveedor WHERE nit=v_proveedor AND activo IS TRUE FOR SHARE;
 IF NOT FOUND THEN RAISE EXCEPTION 'El proveedor no esta activo'; END IF;
 SELECT id_pago_proveedor,estado_pago INTO p_id,v_pagado FROM public.pago_proveedor WHERE id_cotizacion=p_cotizacion FOR UPDATE;
 IF FOUND THEN
  IF lower(coalesce(v_pagado,''))='realizado' THEN RAISE EXCEPTION 'La cotizacion ya fue pagada'; END IF;
  UPDATE public.pago_proveedor SET estado_pago='realizado',fecha_pago=CURRENT_TIMESTAMP,nit_proveedor=v_proveedor WHERE id_pago_proveedor=p_id;
 ELSE
  INSERT INTO public.pago_proveedor(id_cotizacion,nit_proveedor,estado_pago,fecha_pago)
  VALUES(p_cotizacion,v_proveedor,'realizado',CURRENT_TIMESTAMP) RETURNING id_pago_proveedor INTO p_id;
 END IF;
 UPDATE public.cotizacion_solicitud SET estado_cotizacion='pagada' WHERE id_cotizacion=p_cotizacion;
END $$;
ALTER PROCEDURE public.sp_confirmar_pago(integer,text,integer) OWNER TO transporte_operador;
REVOKE ALL ON PROCEDURE public.sp_confirmar_pago(integer,text,integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE public.sp_confirmar_pago(integer,text,integer) TO gerente,admin;
COMMIT;
