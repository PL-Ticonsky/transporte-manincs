BEGIN;

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;

-- Reduce los espacios, quita las tildes y convierte a minúsculas.
CREATE OR REPLACE FUNCTION public.fn_normalizar_texto(p_texto text)
RETURNS text
LANGUAGE sql
STABLE
RETURNS NULL ON NULL INPUT
AS $$
    SELECT lower(public.unaccent(
        btrim(regexp_replace(p_texto, '[[:space:]]+', ' ', 'g'))
    ));
$$;

-- 1. Usuario
-- fn_norm_usuario: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_usuario()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombres := public.fn_normalizar_texto(NEW.nombres);
    NEW.apellidos := public.fn_normalizar_texto(NEW.apellidos);
    NEW.correo := lower(btrim(NEW.correo));

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_usuario
BEFORE INSERT OR UPDATE OF nombres, apellidos, correo ON public.usuario
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_usuario();

-- 2. Proveedor
-- fn_norm_proveedor: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_proveedor()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre_empresa := public.fn_normalizar_texto(NEW.nombre_empresa);
    NEW.correo_contacto := lower(btrim(NEW.correo_contacto));

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_proveedor
BEFORE INSERT OR UPDATE OF nombre_empresa, correo_contacto ON public.proveedor
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_proveedor();

-- 3. Bodega
-- fn_norm_bodega: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_bodega()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre_bodega := public.fn_normalizar_texto(NEW.nombre_bodega);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_bodega
BEFORE INSERT OR UPDATE OF nombre_bodega ON public.bodega
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_bodega();

-- 4. Departamento
-- fn_norm_departamento: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_departamento()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre := public.fn_normalizar_texto(NEW.nombre);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_departamento
BEFORE INSERT OR UPDATE OF nombre ON public.departamento
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_departamento();

-- 5. Municipio
-- fn_norm_municipio: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_municipio()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.nombre := public.fn_normalizar_texto(NEW.nombre);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_municipio
BEFORE INSERT OR UPDATE OF nombre ON public.municipio
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_municipio();

-- 6. Tipo de carga
-- fn_norm_tipo_carga: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_tipo_carga()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.descripcion := public.fn_normalizar_texto(NEW.descripcion);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_tipo_carga
BEFORE INSERT OR UPDATE OF descripcion ON public.tipo_carga
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_tipo_carga();

-- 7. Solicitud
-- fn_norm_solicitud: BEFORE INSERT/UPDATE de los campos de texto indicados abajo.
-- Normaliza NEW antes de guardar y devuelve la fila; no cambia otras tablas.
CREATE OR REPLACE FUNCTION public.fn_norm_solicitud()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    NEW.descripcion_mercancia :=
        public.fn_normalizar_texto(NEW.descripcion_mercancia);

    RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_norm_solicitud
BEFORE INSERT OR UPDATE OF descripcion_mercancia ON public.solicitud
FOR EACH ROW
EXECUTE FUNCTION public.fn_norm_solicitud();

COMMIT;
