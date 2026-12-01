BEGIN;

-- Ejecutar con una cuenta PostgreSQL SUPERUSER de instalacion.
-- El rol tecnico es NOLOGIN y solo escribe mediante las funciones de trigger.
-- La autorizacion de la operacion original permanece en GRANT y RLS.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_catalog.pg_roles WHERE rolname = 'transporte_auditor') THEN
        CREATE ROLE transporte_auditor
            NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT
            NOREPLICATION NOBYPASSRLS;
    END IF;

    -- No reutilizar silenciosamente una cuenta privilegiada o con miembros.
    IF EXISTS (
        SELECT 1 FROM pg_catalog.pg_roles
        WHERE rolname = 'transporte_auditor'
          AND (rolcanlogin OR rolsuper OR rolcreatedb OR rolcreaterole
               OR rolinherit OR rolreplication OR rolbypassrls)
    ) OR EXISTS (
        SELECT 1 FROM pg_catalog.pg_auth_members
        WHERE roleid = 'transporte_auditor'::regrole
           OR member = 'transporte_auditor'::regrole
    ) THEN
        RAISE EXCEPTION 'transporte_auditor debe ser un rol tecnico aislado, NOLOGIN y sin privilegios administrativos ni membresias';
    END IF;
END;
$$;

GRANT USAGE ON SCHEMA public TO transporte_auditor;

-- Permisos limitados a insertar registros de auditoria.
GRANT INSERT ON
    public.audit_usuario,
    public.audit_multa,
    public.audit_telefono,
    public.audit_sudo,
    public.audit_analista,
    public.audit_admin,
    public.audit_gerente,
    public.audit_conductor,
    public.audit_propietario,
    public.audit_gestor_rutas,
    public.audit_proveedor,
    public.audit_bodega,
    public.audit_cotizacion_solicitud,
    public.audit_ruta,
    public.audit_tipo_carga,
    public.audit_salario_base,
    public.audit_tractocamion,
    public.audit_semirremolque,
    public.audit_arriendo_tractocamion,
    public.audit_arriendo_semirremolque,
    public.audit_manifiesto,
    public.audit_liquidacion_conductor,
    public.audit_liquidacion_tractocamion,
    public.audit_liquidacion_semirremolque
TO transporte_auditor;

-- 1. Usuario
-- fn_audit_usuario: función del trigger AFTER de usuario.
-- Construye los datos anteriores/nuevos y los inserta en audit_usuario.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_usuario()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_usuario (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) - 'password_hash' END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) - 'password_hash' END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_usuario
AFTER INSERT OR UPDATE OR DELETE ON public.usuario
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_usuario();

-- fn_audit_multa: función del trigger AFTER de multa.
-- Construye los datos anteriores/nuevos y los inserta en audit_multa.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_multa()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_multa (
        id_multa, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        NEW.id_multa,
        TG_OP,
        clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$'
             THEN session_user::text END,
        CASE WHEN TG_OP = 'UPDATE' THEN to_jsonb(OLD) END,
        to_jsonb(NEW)
    );

    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_multa
AFTER INSERT OR UPDATE ON public.multa
FOR EACH ROW
EXECUTE FUNCTION public.fn_audit_multa();

-- 3. Teléfono
-- fn_audit_telefono: función del trigger AFTER de telefono.
-- Construye los datos anteriores/nuevos y los inserta en audit_telefono.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_telefono()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_telefono (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.telefono ELSE NEW.telefono END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_telefono
AFTER INSERT OR UPDATE OR DELETE ON public.telefono
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_telefono();

-- 4. Sudo
-- fn_audit_sudo: función del trigger AFTER de sudo.
-- Construye los datos anteriores/nuevos y los inserta en audit_sudo.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_sudo()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_sudo (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_sudo
AFTER INSERT OR UPDATE OR DELETE ON public.sudo
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_sudo();

-- 5. Analista
-- fn_audit_analista: función del trigger AFTER de analista.
-- Construye los datos anteriores/nuevos y los inserta en audit_analista.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_analista()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_analista (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_analista
AFTER INSERT OR UPDATE OR DELETE ON public.analista
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_analista();

-- 6. Administrador
-- fn_audit_admin: función del trigger AFTER de admin.
-- Construye los datos anteriores/nuevos y los inserta en audit_admin.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_admin()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_admin (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_admin
AFTER INSERT OR UPDATE OR DELETE ON public.admin
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_admin();

-- 7. Gerente
-- fn_audit_gerente: función del trigger AFTER de gerente.
-- Construye los datos anteriores/nuevos y los inserta en audit_gerente.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_gerente()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_gerente (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_gerente
AFTER INSERT OR UPDATE OR DELETE ON public.gerente
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_gerente();

-- 8. Conductor
-- fn_audit_conductor: función del trigger AFTER de conductor.
-- Construye los datos anteriores/nuevos y los inserta en audit_conductor.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_conductor()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_conductor (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_conductor
AFTER INSERT OR UPDATE OR DELETE ON public.conductor
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_conductor();

-- 9. Propietario
-- fn_audit_propietario: función del trigger AFTER de propietario.
-- Construye los datos anteriores/nuevos y los inserta en audit_propietario.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_propietario()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_propietario (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_propietario
AFTER INSERT OR UPDATE OR DELETE ON public.propietario
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_propietario();

-- 10. Gestor de rutas
-- fn_audit_gestor_rutas: función del trigger AFTER de gestor_rutas.
-- Construye los datos anteriores/nuevos y los inserta en audit_gestor_rutas.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_gestor_rutas()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_gestor_rutas (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.cedula ELSE NEW.cedula END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_gestor_rutas
AFTER INSERT OR UPDATE OR DELETE ON public.gestor_rutas
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_gestor_rutas();

-- 11. Proveedor
-- fn_audit_proveedor: función del trigger AFTER de proveedor.
-- Construye los datos anteriores/nuevos y los inserta en audit_proveedor.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_proveedor()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_proveedor (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.nit ELSE NEW.nit END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_proveedor
AFTER INSERT OR UPDATE OR DELETE ON public.proveedor
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_proveedor();

-- 12. Bodega
-- fn_audit_bodega: función del trigger AFTER de bodega.
-- Construye los datos anteriores/nuevos y los inserta en audit_bodega.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_bodega()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_bodega (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_bodega ELSE NEW.id_bodega END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_bodega
AFTER INSERT OR UPDATE OR DELETE ON public.bodega
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_bodega();

-- 13. Cotización de solicitud
-- fn_audit_cotizacion_solicitud: función del trigger AFTER de cotizacion_solicitud.
-- Construye los datos anteriores/nuevos y los inserta en audit_cotizacion_solicitud.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_cotizacion_solicitud()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_cotizacion_solicitud (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_cotizacion ELSE NEW.id_cotizacion END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_cotizacion_solicitud
AFTER INSERT OR UPDATE OR DELETE ON public.cotizacion_solicitud
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_cotizacion_solicitud();

-- 14. Ruta
-- fn_audit_ruta: función del trigger AFTER de ruta.
-- Construye los datos anteriores/nuevos y los inserta en audit_ruta.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_ruta()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_ruta (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_ruta ELSE NEW.id_ruta END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_ruta
AFTER INSERT OR UPDATE OR DELETE ON public.ruta
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_ruta();

-- 15. Tipo de carga
-- fn_audit_tipo_carga: función del trigger AFTER de tipo_carga.
-- Construye los datos anteriores/nuevos y los inserta en audit_tipo_carga.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_tipo_carga()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_tipo_carga (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_tipo_carga ELSE NEW.id_tipo_carga END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_tipo_carga
AFTER INSERT OR UPDATE OR DELETE ON public.tipo_carga
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_tipo_carga();

-- 16. Salario base
-- fn_audit_salario_base: función del trigger AFTER de salario_base.
-- Construye los datos anteriores/nuevos y los inserta en audit_salario_base.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_salario_base()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_salario_base (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_salario ELSE NEW.id_salario END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_salario_base
AFTER INSERT OR UPDATE OR DELETE ON public.salario_base
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_salario_base();

-- 17. Tractocamión
-- fn_audit_tractocamion: función del trigger AFTER de tractocamion.
-- Construye los datos anteriores/nuevos y los inserta en audit_tractocamion.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_tractocamion()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_tractocamion (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.placa ELSE NEW.placa END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_tractocamion
AFTER INSERT OR UPDATE OR DELETE ON public.tractocamion
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_tractocamion();

-- 18. Semirremolque
-- fn_audit_semirremolque: función del trigger AFTER de semirremolque.
-- Construye los datos anteriores/nuevos y los inserta en audit_semirremolque.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_semirremolque()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_semirremolque (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        CASE WHEN TG_OP = 'DELETE' THEN OLD.placa ELSE NEW.placa END,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_semirremolque
AFTER INSERT OR UPDATE OR DELETE ON public.semirremolque
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_semirremolque();

-- 19. Arriendo de tractocamión
-- fn_audit_arriendo_tractocamion: función del trigger AFTER de arriendo_tractocamion.
-- Construye los datos anteriores/nuevos y los inserta en audit_arriendo_tractocamion.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_arriendo_tractocamion()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_arriendo_tractocamion (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_arriendo_tractocamion
              ELSE NEW.id_arriendo_tractocamion END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_arriendo_tractocamion
AFTER INSERT OR UPDATE OR DELETE ON public.arriendo_tractocamion
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_arriendo_tractocamion();

-- 20. Arriendo de semirremolque
-- fn_audit_arriendo_semirremolque: función del trigger AFTER de arriendo_semirremolque.
-- Construye los datos anteriores/nuevos y los inserta en audit_arriendo_semirremolque.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_arriendo_semirremolque()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_arriendo_semirremolque (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_arriendo_semirremolque
              ELSE NEW.id_arriendo_semirremolque END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_arriendo_semirremolque
AFTER INSERT OR UPDATE OR DELETE ON public.arriendo_semirremolque
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_arriendo_semirremolque();

-- 21. Manifiesto
-- fn_audit_manifiesto: función del trigger AFTER de manifiesto.
-- Construye los datos anteriores/nuevos y los inserta en audit_manifiesto.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_manifiesto()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_manifiesto (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_manifiesto ELSE NEW.id_manifiesto END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_manifiesto
AFTER INSERT OR UPDATE OR DELETE ON public.manifiesto
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_manifiesto();

-- 22. Liquidación de conductor
-- fn_audit_liquidacion_conductor: función del trigger AFTER de liquidacion_conductor.
-- Construye los datos anteriores/nuevos y los inserta en audit_liquidacion_conductor.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_conductor()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_liquidacion_conductor (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_liquidacion_conductor
              ELSE NEW.id_liquidacion_conductor END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_liquidacion_conductor
AFTER INSERT OR UPDATE OR DELETE ON public.liquidacion_conductor
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_liquidacion_conductor();

-- 23. Liquidación de tractocamión
-- fn_audit_liquidacion_tractocamion: función del trigger AFTER de liquidacion_tractocamion.
-- Construye los datos anteriores/nuevos y los inserta en audit_liquidacion_tractocamion.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_tractocamion()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_liquidacion_tractocamion (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_liquidacion_tractocamion
              ELSE NEW.id_liquidacion_tractocamion END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_liquidacion_tractocamion
AFTER INSERT OR UPDATE OR DELETE ON public.liquidacion_tractocamion
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_liquidacion_tractocamion();

-- 24. Liquidación de semirremolque
-- fn_audit_liquidacion_semirremolque: función del trigger AFTER de liquidacion_semirremolque.
-- Construye los datos anteriores/nuevos y los inserta en audit_liquidacion_semirremolque.
-- Conserva session_user como actor; su INSERT se revierte con la operación original.
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_semirremolque()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, pg_temp
AS $$
BEGIN
    INSERT INTO public.audit_liquidacion_semirremolque (
        id_registro, operacion, fecha_operacion, cedula_responsable,
        datos_anteriores, datos_nuevos
    )
    VALUES (
        (CASE WHEN TG_OP = 'DELETE' THEN OLD.id_liquidacion_semirremolque
              ELSE NEW.id_liquidacion_semirremolque END)::text,
        TG_OP, clock_timestamp(),
        CASE WHEN session_user::text ~ '^[0-9]{1,10}$' THEN session_user::text END,
        CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
        CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END
    );
    RETURN NULL;
END;
$$;

CREATE OR REPLACE TRIGGER trg_audit_liquidacion_semirremolque
AFTER INSERT OR UPDATE OR DELETE ON public.liquidacion_semirremolque
FOR EACH ROW EXECUTE FUNCTION public.fn_audit_liquidacion_semirremolque();

-- El propietario de las funciones no es un usuario operativo ni un superusuario.
-- Se conserva session_user como responsable aunque current_user cambie al auditor.
-- Los usuarios no necesitan EXECUTE directo para activar triggers ya instalados.
DO $$
DECLARE
    nombre text;
    secuencia text;
BEGIN
    FOREACH nombre IN ARRAY ARRAY[
        'fn_audit_usuario',
        'fn_audit_multa',
        'fn_audit_telefono',
        'fn_audit_sudo',
        'fn_audit_analista',
        'fn_audit_admin',
        'fn_audit_gerente',
        'fn_audit_conductor',
        'fn_audit_propietario',
        'fn_audit_gestor_rutas',
        'fn_audit_proveedor',
        'fn_audit_bodega',
        'fn_audit_cotizacion_solicitud',
        'fn_audit_ruta',
        'fn_audit_tipo_carga',
        'fn_audit_salario_base',
        'fn_audit_tractocamion',
        'fn_audit_semirremolque',
        'fn_audit_arriendo_tractocamion',
        'fn_audit_arriendo_semirremolque',
        'fn_audit_manifiesto',
        'fn_audit_liquidacion_conductor',
        'fn_audit_liquidacion_tractocamion',
        'fn_audit_liquidacion_semirremolque'
    ] LOOP
        EXECUTE format('ALTER FUNCTION public.%I() OWNER TO transporte_auditor', nombre);
        EXECUTE format('REVOKE ALL ON FUNCTION public.%I() FROM PUBLIC', nombre);
    END LOOP;

    -- Solo las secuencias identity de las tablas auditadas; no las operativas.
    FOREACH nombre IN ARRAY ARRAY[
        'audit_usuario',
        'audit_multa',
        'audit_telefono',
        'audit_sudo',
        'audit_analista',
        'audit_admin',
        'audit_gerente',
        'audit_conductor',
        'audit_propietario',
        'audit_gestor_rutas',
        'audit_proveedor',
        'audit_bodega',
        'audit_cotizacion_solicitud',
        'audit_ruta',
        'audit_tipo_carga',
        'audit_salario_base',
        'audit_tractocamion',
        'audit_semirremolque',
        'audit_arriendo_tractocamion',
        'audit_arriendo_semirremolque',
        'audit_manifiesto',
        'audit_liquidacion_conductor',
        'audit_liquidacion_tractocamion',
        'audit_liquidacion_semirremolque'
    ] LOOP
        secuencia := pg_catalog.pg_get_serial_sequence(
            format('public.%I', nombre), 'id_auditoria'
        );
        IF secuencia IS NOT NULL THEN
            EXECUTE format('GRANT USAGE ON SEQUENCE %s TO transporte_auditor', secuencia);
        END IF;
    END LOOP;
END;
$$;

COMMIT;
