BEGIN;
-- 1. Usuario
CREATE OR REPLACE FUNCTION public.fn_audit_usuario()
RETURNS trigger LANGUAGE plpgsql AS $$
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

CREATE OR REPLACE FUNCTION public.fn_audit_multa()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_telefono()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_sudo()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_analista()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_admin()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_gerente()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_conductor()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_propietario()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_gestor_rutas()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_proveedor()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_bodega()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_cotizacion_solicitud()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_ruta()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_tipo_carga()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_salario_base()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_tractocamion()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_semirremolque()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_arriendo_tractocamion()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_arriendo_semirremolque()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_manifiesto()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_conductor()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_tractocamion()
RETURNS trigger LANGUAGE plpgsql AS $$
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
CREATE OR REPLACE FUNCTION public.fn_audit_liquidacion_semirremolque()
RETURNS trigger LANGUAGE plpgsql AS $$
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

COMMIT;
