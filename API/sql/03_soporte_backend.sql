-- Complemento para el backend. Ejecutar como administrador después de los SQL
-- maestros del proyecto. No modifica las 53 tablas operativas/de auditoría.
BEGIN;

-- Lecturas necesarias para validar asignaciones en Java sin ampliar escrituras.
GRANT SELECT ON public.pago_proveedor, public.bodega, public.proveedor,
                public.ruta, public.ruta_segmento TO admin;
GRANT SELECT ON public.ruta_segmento TO analista;

DROP POLICY IF EXISTS rls_backend_admin_pago_select ON public.pago_proveedor;
CREATE POLICY rls_backend_admin_pago_select ON public.pago_proveedor
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_admin_bodega_select ON public.bodega;
CREATE POLICY rls_backend_admin_bodega_select ON public.bodega
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_admin_ruta_select ON public.ruta;
CREATE POLICY rls_backend_admin_ruta_select ON public.ruta
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_admin_segmento_select ON public.ruta_segmento;
CREATE POLICY rls_backend_admin_segmento_select ON public.ruta_segmento
FOR SELECT TO admin USING (true);
DROP POLICY IF EXISTS rls_backend_analista_segmento_select ON public.ruta_segmento;
CREATE POLICY rls_backend_analista_segmento_select ON public.ruta_segmento
FOR SELECT TO analista USING (true);

-- Proyección limitada para detectar ocupación entre administradores distintos.
-- El propietario de la vista debe ser la cuenta de instalación, nunca un LOGIN
-- operativo. La lógica de validación y las transacciones permanecen en Java.
CREATE OR REPLACE VIEW public.disponibilidad_manifiestos
WITH (security_barrier=true) AS
SELECT m.id_manifiesto, m.placa_tractocamion, m.placa_semirremolque,
       m.cedula_conductor, m.id_ruta, m.id_pago_proveedor,
       m.fecha_inicio, m.fecha_finalizacion, m.estado_manifiesto,
       c.id_cotizacion, s.id_solicitud, s.id_bodega_origen, s.id_tipo_carga,
       c.peso_cotizado_kg, s.peso_carga_kg, tc.requiere_refrigeracion
FROM public.manifiesto m
JOIN public.pago_proveedor p ON p.id_pago_proveedor=m.id_pago_proveedor
JOIN public.cotizacion_solicitud c ON c.id_cotizacion=p.id_cotizacion
JOIN public.solicitud s ON s.id_solicitud=c.id_solicitud
JOIN public.bodega b ON b.id_bodega=s.id_bodega_origen
JOIN public.tipo_carga tc ON tc.id_tipo_carga=s.id_tipo_carga
JOIN public.tractocamion t ON t.placa=m.placa_tractocamion
JOIN public.semirremolque r ON r.placa=m.placa_semirremolque
WHERE pg_has_role(session_user,'admin','member')
   OR pg_has_role(session_user,'gestor_rutas','member')
   OR (pg_has_role(session_user,'propietario','member')
       AND session_user::text IN (t.cedula_propietario,r.cedula_propietario))
   OR (pg_has_role(session_user,'gerente','member') AND b.cedula_gerente=session_user::text)
   OR (pg_has_role(session_user,'analista','member') AND c.cedula_analista=session_user::text);
REVOKE ALL ON public.disponibilidad_manifiestos FROM PUBLIC;
GRANT SELECT ON public.disponibilidad_manifiestos
TO admin, propietario, gestor_rutas, gerente, analista;

-- Registro técnico de idempotencia; no es una entidad comercial ni se publica
-- como CRUD. La reserva, el resultado y los datos se confirman juntos.
CREATE TABLE IF NOT EXISTS public.api_idempotencia (
    cedula text NOT NULL,
    clave uuid NOT NULL,
    huella text NOT NULL,
    respuesta text,
    fecha_creacion timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (cedula,clave)
);
ALTER TABLE public.api_idempotencia ENABLE ROW LEVEL SECURITY;
GRANT SELECT,INSERT ON public.api_idempotencia TO usuario,sudo;
GRANT UPDATE (respuesta) ON public.api_idempotencia TO usuario,sudo;
DROP POLICY IF EXISTS rls_idempotencia_propia ON public.api_idempotencia;
CREATE POLICY rls_idempotencia_propia ON public.api_idempotencia
TO usuario,sudo USING (cedula=session_user::text)
WITH CHECK (cedula=session_user::text);
COMMIT;
