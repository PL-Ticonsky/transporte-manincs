------------------------------------------------------------
-- 1. ACTIVAR RLS EN LAS TABLAS
------------------------------------------------------------

ALTER TABLE usuario ENABLE ROW LEVEL SECURITY;

ALTER TABLE multa ENABLE ROW LEVEL SECURITY;


------------------------------------------------------------
-- 2. SELECT: CONSULTAR SU PROPIO REGISTRO
------------------------------------------------------------

CREATE POLICY rls_usuario_select
ON usuario
FOR SELECT
TO usuario
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. INSERT: REGISTRAR SU PROPIA INFORMACION
------------------------------------------------------------

CREATE POLICY rls_usuario_insert
ON usuario
FOR INSERT
TO usuario
WITH CHECK (
    cedula = session_user
);


------------------------------------------------------------
-- 4. UPDATE: MODIFICAR SU PROPIO REGISTRO
------------------------------------------------------------

CREATE POLICY rls_usuario_update
ON usuario
FOR UPDATE
TO usuario
USING (
    cedula = session_user
)
WITH CHECK (
    cedula = session_user
);


------------------------------------------------------------
-- 5. SELECT: CONSULTAR SUS PROPIAS MULTAS
------------------------------------------------------------

CREATE POLICY rls_usuario_multa_select
ON multa
FOR SELECT
TO usuario
USING (
    cedula_usuario = session_user
);

------------------------------------------------------------
-- 1. ACTIVAR RLS EN LAS TABLAS
------------------------------------------------------------

ALTER TABLE salario_base ENABLE ROW LEVEL SECURITY;

ALTER TABLE manifiesto ENABLE ROW LEVEL SECURITY;

ALTER TABLE liquidacion_conductor ENABLE ROW LEVEL SECURITY;


------------------------------------------------------------
-- 2. SELECT: CONSULTAR SU SALARIO BASE
------------------------------------------------------------

CREATE POLICY rls_conductor_salario_select
ON salario_base
FOR SELECT
TO conductor
USING (
    cedula_conductor = session_user
);


------------------------------------------------------------
-- 3. SELECT: CONSULTAR SUS MANIFIESTOS
------------------------------------------------------------

CREATE POLICY rls_conductor_manifiesto_select
ON manifiesto
FOR SELECT
TO conductor
USING (
    cedula_conductor = session_user
);


------------------------------------------------------------
-- 4. SELECT: CONSULTAR SUS LIQUIDACIONES
------------------------------------------------------------

CREATE POLICY rls_conductor_liquidacion_select
ON liquidacion_conductor
FOR SELECT
TO conductor
USING (
    EXISTS (
        SELECT 1
        FROM manifiesto m
        WHERE m.id_manifiesto =
              liquidacion_conductor.id_manifiesto
          AND m.cedula_conductor = session_user
    )
);

------------------------------------------------------------
-- 1. ACTIVAR RLS EN LAS TABLAS
------------------------------------------------------------

ALTER TABLE tractocamion ENABLE ROW LEVEL SECURITY;
ALTER TABLE semirremolque ENABLE ROW LEVEL SECURITY;

ALTER TABLE arriendo_tractocamion ENABLE ROW LEVEL SECURITY;
ALTER TABLE arriendo_semirremolque ENABLE ROW LEVEL SECURITY;

ALTER TABLE liquidacion_tractocamion ENABLE ROW LEVEL SECURITY;
ALTER TABLE liquidacion_semirremolque ENABLE ROW LEVEL SECURITY;

-- RLS de manifiesto ya fue activado para conductor.


------------------------------------------------------------
-- 2. SELECT: SUS TRACTOCAMIONES
------------------------------------------------------------

CREATE POLICY rls_propietario_tractocamion_select
ON tractocamion
FOR SELECT
TO propietario
USING (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 3. INSERT: REGISTRAR TRACTOCAMIONES PROPIOS
------------------------------------------------------------

CREATE POLICY rls_propietario_tractocamion_insert
ON tractocamion
FOR INSERT
TO propietario
WITH CHECK (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 4. SELECT: SUS SEMIRREMOLQUES
------------------------------------------------------------

CREATE POLICY rls_propietario_semirremolque_select
ON semirremolque
FOR SELECT
TO propietario
USING (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 5. INSERT: REGISTRAR SEMIRREMOLQUES PROPIOS
------------------------------------------------------------

CREATE POLICY rls_propietario_semirremolque_insert
ON semirremolque
FOR INSERT
TO propietario
WITH CHECK (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- 6. SELECT: ARRIENDOS DE SUS TRACTOCAMIONES
------------------------------------------------------------

CREATE POLICY rls_propietario_arriendo_tractocamion_select
ON arriendo_tractocamion
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM tractocamion t
        WHERE t.placa = arriendo_tractocamion.placa_tractocamion
          AND t.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 7. SELECT: ARRIENDOS DE SUS SEMIRREMOLQUES
------------------------------------------------------------

CREATE POLICY rls_propietario_arriendo_semirremolque_select
ON arriendo_semirremolque
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM semirremolque s
        WHERE s.placa = arriendo_semirremolque.placa_semirremolque
          AND s.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 8. SELECT: MANIFIESTOS DE SUS VEHICULOS
------------------------------------------------------------

CREATE POLICY rls_propietario_manifiesto_select
ON manifiesto
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM tractocamion t
        WHERE t.placa = manifiesto.placa_tractocamion
          AND t.cedula_propietario = session_user
    )
    OR
    EXISTS (
        SELECT 1
        FROM semirremolque s
        WHERE s.placa = manifiesto.placa_semirremolque
          AND s.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 9. SELECT: LIQUIDACIONES DE SUS TRACTOCAMIONES
------------------------------------------------------------

CREATE POLICY rls_propietario_liquidacion_tractocamion_select
ON liquidacion_tractocamion
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM manifiesto m
        JOIN tractocamion t
          ON t.placa = m.placa_tractocamion
        WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto
          AND t.cedula_propietario = session_user
    )
);


------------------------------------------------------------
-- 10. SELECT: LIQUIDACIONES DE SUS SEMIRREMOLQUES
------------------------------------------------------------

CREATE POLICY rls_propietario_liquidacion_semirremolque_select
ON liquidacion_semirremolque
FOR SELECT
TO propietario
USING (
    EXISTS (
        SELECT 1
        FROM manifiesto m
        JOIN semirremolque s
          ON s.placa = m.placa_semirremolque
        WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto
          AND s.cedula_propietario = session_user
    )
);

------------------------------------------------------------
-- PROPIETARIO: UPDATE TRACTOCAMION
------------------------------------------------------------

CREATE POLICY rls_propietario_tractocamion_update
ON tractocamion
FOR UPDATE
TO propietario
USING (
    cedula_propietario = session_user
)
WITH CHECK (
    cedula_propietario = session_user
);


------------------------------------------------------------
-- PROPIETARIO: UPDATE SEMIRREMOLQUE
------------------------------------------------------------

CREATE POLICY rls_propietario_semirremolque_update
ON semirremolque
FOR UPDATE
TO propietario
USING (
    cedula_propietario = session_user
)
WITH CHECK (
    cedula_propietario = session_user
);

------------------------------------------------------------
-- 1. ACTIVAR RLS
------------------------------------------------------------

ALTER TABLE gerente ENABLE ROW LEVEL SECURITY;
ALTER TABLE bodega ENABLE ROW LEVEL SECURITY;
ALTER TABLE solicitud ENABLE ROW LEVEL SECURITY;
ALTER TABLE cotizacion_solicitud ENABLE ROW LEVEL SECURITY;
ALTER TABLE pago_proveedor ENABLE ROW LEVEL SECURITY;

-- manifiesto ya tiene RLS habilitado.


------------------------------------------------------------
-- 2. SELECT: SU REGISTRO COMO GERENTE
------------------------------------------------------------

CREATE POLICY rls_gerente_select
ON gerente
FOR SELECT
TO gerente
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. SELECT: SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_bodega_select
ON bodega
FOR SELECT
TO gerente
USING (
    cedula_gerente = session_user
);


------------------------------------------------------------
-- 4. UPDATE: SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_bodega_update
ON bodega
FOR UPDATE
TO gerente
USING (
    cedula_gerente = session_user
)
WITH CHECK (
    cedula_gerente = session_user
);


------------------------------------------------------------
-- 5. SELECT: SOLICITUDES DE SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_solicitud_select
ON solicitud
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 6. INSERT: SOLICITUDES DE SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_solicitud_insert
ON solicitud
FOR INSERT
TO gerente
WITH CHECK (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 7. UPDATE: SOLICITUDES DE SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_solicitud_update
ON solicitud
FOR UPDATE
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
)
WITH CHECK (
    EXISTS (
        SELECT 1
        FROM bodega b
        WHERE b.id_bodega = solicitud.id_bodega_origen
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 8. SELECT: COTIZACIONES DE SUS SOLICITUDES
------------------------------------------------------------

CREATE POLICY rls_gerente_cotizacion_select
ON cotizacion_solicitud
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM solicitud s
        JOIN bodega b
          ON b.id_bodega = s.id_bodega_origen
        WHERE s.id_solicitud = cotizacion_solicitud.id_solicitud
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 9. SELECT: PAGOS RELACIONADOS CON SU BODEGA
------------------------------------------------------------

CREATE POLICY rls_gerente_pago_select
ON pago_proveedor
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM cotizacion_solicitud c
        JOIN solicitud s
          ON s.id_solicitud = c.id_solicitud
        JOIN bodega b
          ON b.id_bodega = s.id_bodega_origen
        WHERE c.id_cotizacion = pago_proveedor.id_cotizacion
          AND b.cedula_gerente = session_user
    )
);


------------------------------------------------------------
-- 10. SELECT: MANIFIESTOS RELACIONADOS
------------------------------------------------------------

CREATE POLICY rls_gerente_manifiesto_select
ON manifiesto
FOR SELECT
TO gerente
USING (
    EXISTS (
        SELECT 1
        FROM pago_proveedor p
        JOIN cotizacion_solicitud c
          ON c.id_cotizacion = p.id_cotizacion
        JOIN solicitud s
          ON s.id_solicitud = c.id_solicitud
        JOIN bodega b
          ON b.id_bodega = s.id_bodega_origen
        WHERE p.id_pago_proveedor = manifiesto.id_pago_proveedor
          AND b.cedula_gerente = session_user
    )
);

------------------------------------------------------------
-- FIN RLS GERENTE
------------------------------------------------------------

------------------------------------------------------------
-- 1. ACTIVAR RLS
------------------------------------------------------------

ALTER TABLE analista ENABLE ROW LEVEL SECURITY;

-- solicitud, cotizacion_solicitud y pago_proveedor
-- ya tienen RLS habilitado en el bloque de gerente.


------------------------------------------------------------
-- 2. SELECT: CONSULTAR SU REGISTRO COMO ANALISTA
------------------------------------------------------------

CREATE POLICY rls_analista_select
ON analista
FOR SELECT
TO analista
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. SELECT: CONSULTAR TODAS LAS SOLICITUDES
------------------------------------------------------------

CREATE POLICY rls_analista_solicitud_select
ON solicitud
FOR SELECT
TO analista
USING (true);


------------------------------------------------------------
-- 4. SELECT: CONSULTAR TODAS LAS COTIZACIONES
------------------------------------------------------------

CREATE POLICY rls_analista_cotizacion_select
ON cotizacion_solicitud
FOR SELECT
TO analista
USING (true);


------------------------------------------------------------
-- 5. INSERT: CREAR SUS PROPIAS COTIZACIONES
------------------------------------------------------------

CREATE POLICY rls_analista_cotizacion_insert
ON cotizacion_solicitud
FOR INSERT
TO analista
WITH CHECK (
    cedula_analista = session_user
);


------------------------------------------------------------
-- 6. UPDATE: MODIFICAR SUS PROPIAS COTIZACIONES
------------------------------------------------------------

CREATE POLICY rls_analista_cotizacion_update
ON cotizacion_solicitud
FOR UPDATE
TO analista
USING (
    cedula_analista = session_user
)
WITH CHECK (
    cedula_analista = session_user
);


------------------------------------------------------------
-- 7. SELECT: CONSULTAR TODOS LOS PAGOS
------------------------------------------------------------

CREATE POLICY rls_analista_pago_select
ON pago_proveedor
FOR SELECT
TO analista
USING (true);


------------------------------------------------------------
-- FIN RLS ANALISTA
------------------------------------------------------------

------------------------------------------------------------

-- 6. RLS ADMIN

------------------------------------------------------------

  

ALTER TABLE admin ENABLE ROW LEVEL SECURITY;

ALTER TABLE conductor ENABLE ROW LEVEL SECURITY;

ALTER TABLE propietario ENABLE ROW LEVEL SECURITY;

ALTER TABLE tipo_carga ENABLE ROW LEVEL SECURITY;

  

-- SELECT: registro propio

CREATE POLICY rls_admin_select

ON admin FOR SELECT TO admin

USING (cedula = session_user);

  

-- SELECT: conductores

CREATE POLICY rls_admin_conductor_select

ON conductor FOR SELECT TO admin

USING (true);

  

-- SELECT: propietarios

CREATE POLICY rls_admin_propietario_select

ON propietario FOR SELECT TO admin

USING (true);

  

-- SELECT: tractocamiones

CREATE POLICY rls_admin_tractocamion_select

ON tractocamion FOR SELECT TO admin

USING (true);

  

-- SELECT: semirremolques

CREATE POLICY rls_admin_semirremolque_select

ON semirremolque FOR SELECT TO admin

USING (true);

  

-- SELECT: arriendos de tractocamiones

CREATE POLICY rls_admin_arriendo_tractocamion_select

ON arriendo_tractocamion FOR SELECT TO admin

USING (true);

  

-- SELECT: arriendos de semirremolques

CREATE POLICY rls_admin_arriendo_semirremolque_select

ON arriendo_semirremolque FOR SELECT TO admin

USING (true);

  

-- INSERT: arriendos de tractocamiones

CREATE POLICY rls_admin_arriendo_tractocamion_insert

ON arriendo_tractocamion FOR INSERT TO admin

WITH CHECK (true);

  

-- UPDATE: arriendos de tractocamiones

CREATE POLICY rls_admin_arriendo_tractocamion_update

ON arriendo_tractocamion FOR UPDATE TO admin

USING (true)

WITH CHECK (true);

  

-- INSERT: arriendos de semirremolques

CREATE POLICY rls_admin_arriendo_semirremolque_insert

ON arriendo_semirremolque FOR INSERT TO admin

WITH CHECK (true);

  

-- UPDATE: arriendos de semirremolques

CREATE POLICY rls_admin_arriendo_semirremolque_update

ON arriendo_semirremolque FOR UPDATE TO admin

USING (true)

WITH CHECK (true);

  

-- SELECT: manifiestos creados por este administrador

CREATE POLICY rls_admin_manifiesto_select

ON manifiesto FOR SELECT TO admin

USING (cedula_admin = session_user);

  

-- INSERT: manifiestos con su propia cedula

CREATE POLICY rls_admin_manifiesto_insert

ON manifiesto FOR INSERT TO admin

WITH CHECK (cedula_admin = session_user);

  

-- UPDATE: manifiestos propios

CREATE POLICY rls_admin_manifiesto_update

ON manifiesto FOR UPDATE TO admin

USING (cedula_admin = session_user)

WITH CHECK (cedula_admin = session_user);

  

-- SELECT: liquidaciones de conductor de manifiestos propios

CREATE POLICY rls_admin_liquidacion_conductor_select

ON liquidacion_conductor FOR SELECT TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- INSERT: liquidaciones de conductor de manifiestos propios

CREATE POLICY rls_admin_liquidacion_conductor_insert

ON liquidacion_conductor FOR INSERT TO admin

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- UPDATE: liquidaciones de conductor de manifiestos propios

CREATE POLICY rls_admin_liquidacion_conductor_update

ON liquidacion_conductor FOR UPDATE TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

)

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_conductor.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- SELECT: liquidaciones de tractocamion de manifiestos propios

CREATE POLICY rls_admin_liquidacion_tractocamion_select

ON liquidacion_tractocamion FOR SELECT TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- INSERT: liquidaciones de tractocamion de manifiestos propios

CREATE POLICY rls_admin_liquidacion_tractocamion_insert

ON liquidacion_tractocamion FOR INSERT TO admin

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- UPDATE: liquidaciones de tractocamion de manifiestos propios

CREATE POLICY rls_admin_liquidacion_tractocamion_update

ON liquidacion_tractocamion FOR UPDATE TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

)

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_tractocamion.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- SELECT: liquidaciones de semirremolque de manifiestos propios

CREATE POLICY rls_admin_liquidacion_semirremolque_select

ON liquidacion_semirremolque FOR SELECT TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- INSERT: liquidaciones de semirremolque de manifiestos propios

CREATE POLICY rls_admin_liquidacion_semirremolque_insert

ON liquidacion_semirremolque FOR INSERT TO admin

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- UPDATE: liquidaciones de semirremolque de manifiestos propios

CREATE POLICY rls_admin_liquidacion_semirremolque_update

ON liquidacion_semirremolque FOR UPDATE TO admin

USING (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

)

WITH CHECK (

EXISTS (

SELECT 1

FROM manifiesto m

WHERE m.id_manifiesto = liquidacion_semirremolque.id_manifiesto

AND m.cedula_admin = session_user

)

);

  

-- SELECT: cotizaciones

CREATE POLICY rls_admin_cotizacion_select

ON cotizacion_solicitud FOR SELECT TO admin

USING (true);

  

-- SELECT: solicitudes

CREATE POLICY rls_admin_solicitud_select

ON solicitud FOR SELECT TO admin

USING (true);

  

-- SELECT: tipo de carga

CREATE POLICY rls_admin_tipo_carga_select

ON tipo_carga FOR SELECT TO admin

USING (true);

  

-- INSERT: tipo de carga

CREATE POLICY rls_admin_tipo_carga_insert

ON tipo_carga FOR INSERT TO admin

WITH CHECK (true);

  

-- UPDATE: tipo de carga

CREATE POLICY rls_admin_tipo_carga_update

ON tipo_carga FOR UPDATE TO admin

USING (true)

WITH CHECK (true);

------------------------------------------------------------
-- 1. ACTIVAR RLS
------------------------------------------------------------

ALTER TABLE gestor_rutas ENABLE ROW LEVEL SECURITY;

ALTER TABLE ruta ENABLE ROW LEVEL SECURITY;

ALTER TABLE ruta_segmento ENABLE ROW LEVEL SECURITY;


------------------------------------------------------------
-- 2. SELECT: SU REGISTRO COMO GESTOR DE RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_rutas_select
ON gestor_rutas
FOR SELECT
TO gestor_rutas
USING (
    cedula = session_user
);


------------------------------------------------------------
-- 3. SELECT: CONSULTAR TODAS LAS RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_select
ON ruta
FOR SELECT
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- 4. INSERT: CREAR RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_insert
ON ruta
FOR INSERT
TO gestor_rutas
WITH CHECK (true);


------------------------------------------------------------
-- 5. UPDATE: MODIFICAR RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_update
ON ruta
FOR UPDATE
TO gestor_rutas
USING (true)
WITH CHECK (true);


------------------------------------------------------------
-- 6. DELETE: ELIMINAR RUTAS
------------------------------------------------------------

CREATE POLICY rls_gestor_ruta_delete
ON ruta
FOR DELETE
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- 7. SELECT: CONSULTAR TODOS LOS SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_select
ON ruta_segmento
FOR SELECT
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- 8. INSERT: CREAR SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_insert
ON ruta_segmento
FOR INSERT
TO gestor_rutas
WITH CHECK (true);


------------------------------------------------------------
-- 9. UPDATE: MODIFICAR SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_update
ON ruta_segmento
FOR UPDATE
TO gestor_rutas
USING (true)
WITH CHECK (true);


------------------------------------------------------------
-- 10. DELETE: ELIMINAR SEGMENTOS
------------------------------------------------------------

CREATE POLICY rls_gestor_segmento_delete
ON ruta_segmento
FOR DELETE
TO gestor_rutas
USING (true);


------------------------------------------------------------
-- FIN RLS GESTOR_RUTAS
------------------------------------------------------------

------------------------------------------------------------
-- LECTURAS COMPLEMENTARIAS: GERENTE, ANALISTA E IDENTIDAD
------------------------------------------------------------

-- El catalogo de cargas es compartido; las solicitudes siguen filtradas
-- por la bodega del gerente mediante las politicas anteriores.
CREATE POLICY rls_gerente_tipo_carga_select
ON tipo_carga FOR SELECT TO gerente
USING (true);

CREATE POLICY rls_analista_tipo_carga_select
ON tipo_carga FOR SELECT TO analista
USING (true);

CREATE POLICY rls_analista_ruta_select
ON ruta FOR SELECT TO analista
USING (true);

-- Lectura de la identidad propia para los JOIN de fn_roles_usuario.
-- Los GRANT del rol usuario solo exponen cedula en estas tablas.
-- Las politicas existentes conservan el acceso operativo de cada rol.
ALTER TABLE sudo ENABLE ROW LEVEL SECURITY;

CREATE POLICY rls_usuario_sudo_select
ON sudo FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_admin_select
ON admin FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_analista_select
ON analista FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_gerente_select
ON gerente FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_conductor_select
ON conductor FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_propietario_select
ON propietario FOR SELECT TO usuario
USING (cedula = session_user);

CREATE POLICY rls_usuario_gestor_rutas_select
ON gestor_rutas FOR SELECT TO usuario
USING (cedula = session_user);

------------------------------------------------------------
-- 1. RLS SUDO: ACCESO GLOBAL DE LECTURA
------------------------------------------------------------

DO $$
DECLARE
    tabla RECORD;
BEGIN
    FOR tabla IN
        SELECT
            n.nspname AS esquema,
            c.relname AS nombre_tabla
        FROM pg_class c
        JOIN pg_namespace n
            ON n.oid = c.relnamespace
        WHERE n.nspname = 'public'
          AND c.relkind IN ('r', 'p')
          AND c.relrowsecurity = true
    LOOP
        EXECUTE format(
            'CREATE POLICY rls_sudo_select
             ON %I.%I
             FOR SELECT
             TO sudo
             USING (true)',
            tabla.esquema,
            tabla.nombre_tabla
        );
    END LOOP;
END;
$$;

------------------------------------------------------------
-- FIN RLS SUDO
------------------------------------------------------------
