-- FUNCIÓN fn_roles_usuario: consulta roles usuario.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_roles_usuario(p_cedula text)
RETURNS TABLE (rol text)
LANGUAGE sql
STABLE
AS $$
    SELECT r.rol
    FROM public.usuario u
    LEFT JOIN public.sudo s ON s.cedula = u.cedula
    LEFT JOIN public.admin a ON a.cedula = u.cedula
    LEFT JOIN public.analista an ON an.cedula = u.cedula
    LEFT JOIN public.gerente g ON g.cedula = u.cedula
    LEFT JOIN public.conductor c ON c.cedula = u.cedula
    LEFT JOIN public.propietario p ON p.cedula = u.cedula
    LEFT JOIN public.gestor_rutas gr ON gr.cedula = u.cedula
    CROSS JOIN LATERAL (
        VALUES
            ('sudo', s.cedula),
            ('admin', a.cedula),
            ('analista', an.cedula),
            ('gerente', g.cedula),
            ('conductor', c.cedula),
            ('propietario', p.cedula),
            ('gestor_rutas', gr.cedula)
    ) AS r(rol, cedula_rol)
    WHERE u.cedula = p_cedula
      AND r.cedula_rol IS NOT NULL
    ORDER BY r.rol;
$$;

-- FUNCIÓN fn_historial_semirremolque: consulta historial semirremolque.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_historial_semirremolque(p_placa text)
RETURNS TABLE (tipo text, fecha timestamptz, datos jsonb)
LANGUAGE sql
STABLE
AS $$
    SELECT 'manifiesto'::text,
           COALESCE(m.fecha_inicio, m.fecha_creacion),
           to_jsonb(m)
    FROM public.manifiesto m
    WHERE m.placa_semirremolque = p_placa

    UNION ALL

    SELECT 'arriendo',
           a.fecha_inicio::timestamp AT TIME ZONE 'America/Bogota',
           to_jsonb(a)
    FROM public.arriendo_semirremolque a
    WHERE a.placa_semirremolque = p_placa

    UNION ALL

    SELECT 'liquidacion', l.fecha_liquidacion, to_jsonb(l)
    FROM public.liquidacion_semirremolque l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_semirremolque = p_placa

    ORDER BY 2 DESC NULLS LAST, 1;
$$;

-- FUNCIÓN fn_historial_tractocamion: consulta historial tractocamion.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_historial_tractocamion(p_placa text)
RETURNS TABLE (tipo text, fecha timestamptz, datos jsonb)
LANGUAGE sql
STABLE
AS $$
    SELECT 'manifiesto'::text,
           COALESCE(m.fecha_inicio, m.fecha_creacion),
           to_jsonb(m)
    FROM public.manifiesto m
    WHERE m.placa_tractocamion = p_placa

    UNION ALL

    SELECT 'arriendo',
           a.fecha_inicio::timestamp AT TIME ZONE 'America/Bogota',
           to_jsonb(a)
    FROM public.arriendo_tractocamion a
    WHERE a.placa_tractocamion = p_placa

    UNION ALL

    SELECT 'liquidacion', l.fecha_liquidacion, to_jsonb(l)
    FROM public.liquidacion_tractocamion l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_tractocamion = p_placa

    ORDER BY 2 DESC NULLS LAST, 1;
$$;

-- FUNCIÓN fn_total_arriendos_semirremolque: consulta total arriendos semirremolque.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_total_arriendos_semirremolque(p_placa text)
RETURNS TABLE (
    cantidad_arriendos bigint,
    total_pactado numeric,
    total_pagado numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT count(*),
           COALESCE(sum(a.valor_arriendo), 0),
           COALESCE(
               sum(a.valor_arriendo) FILTER (
                   WHERE a.estado_pago = 'pagado' AND a.fecha_pago IS NOT NULL
               ),
               0
           )
    FROM public.arriendo_semirremolque a
    WHERE a.placa_semirremolque = p_placa;
$$;

-- FUNCIÓN fn_total_arriendos_tractocamion: consulta total arriendos tractocamion.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_total_arriendos_tractocamion(p_placa text)
RETURNS TABLE (
    cantidad_arriendos bigint,
    total_pactado numeric,
    total_pagado numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT count(*),
           COALESCE(sum(a.valor_arriendo), 0),
           COALESCE(
               sum(a.valor_arriendo) FILTER (
                   WHERE a.estado_pago = 'pagado' AND a.fecha_pago IS NOT NULL
               ),
               0
           )
    FROM public.arriendo_tractocamion a
    WHERE a.placa_tractocamion = p_placa;
$$;

-- FUNCIÓN fn_pagos_semirremolque: consulta pagos semirremolque.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_pagos_semirremolque(p_placa text)
RETURNS TABLE (
    origen text,
    id_registro integer,
    fecha_pago timestamptz,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'arriendo'::text,
           a.id_arriendo_semirremolque,
           a.fecha_pago,
           a.valor_arriendo
    FROM public.arriendo_semirremolque a
    WHERE a.placa_semirremolque = p_placa
      AND a.estado_pago = 'pagado'
      AND a.fecha_pago IS NOT NULL

    UNION ALL

    SELECT 'liquidacion',
           l.id_liquidacion_semirremolque,
           l.fecha_pago,
           l.valor_final
    FROM public.liquidacion_semirremolque l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_semirremolque = p_placa
      AND l.estado_pago = 'pagado'
      AND l.fecha_pago IS NOT NULL

    ORDER BY 3 DESC, 1, 2;
$$;

-- FUNCIÓN fn_pagos_tractocamion: consulta pagos tractocamion.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_pagos_tractocamion(p_placa text)
RETURNS TABLE (
    origen text,
    id_registro integer,
    fecha_pago timestamptz,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'arriendo'::text,
           a.id_arriendo_tractocamion,
           a.fecha_pago,
           a.valor_arriendo
    FROM public.arriendo_tractocamion a
    WHERE a.placa_tractocamion = p_placa
      AND a.estado_pago = 'pagado'
      AND a.fecha_pago IS NOT NULL

    UNION ALL

    SELECT 'liquidacion',
           l.id_liquidacion_tractocamion,
           l.fecha_pago,
           l.valor_final
    FROM public.liquidacion_tractocamion l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.placa_tractocamion = p_placa
      AND l.estado_pago = 'pagado'
      AND l.fecha_pago IS NOT NULL

    ORDER BY 3 DESC, 1, 2;
$$;

-- FUNCIÓN fn_ingresos_conductor: consulta ingresos conductor.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_ingresos_conductor(
    p_cedula text,
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    concepto text,
    id_registro integer,
    desde date,
    hasta date,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'liquidacion_pagada'::text,
           l.id_liquidacion_conductor,
           (l.fecha_pago AT TIME ZONE 'America/Bogota')::date,
           (l.fecha_pago AT TIME ZONE 'America/Bogota')::date,
           l.valor_final
    FROM public.liquidacion_conductor l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE m.cedula_conductor = p_cedula
      AND l.estado_pago = 'pagado'
      AND (l.fecha_pago AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta

    UNION ALL

    SELECT 'salario_base_contractual',
           s.id_salario,
           GREATEST(s.fecha_inicio_vigencia, p_desde),
           LEAST(COALESCE(s.fecha_fin_vigencia, p_hasta), p_hasta),
           s.valor_salario
    FROM public.salario_base s
    WHERE s.cedula_conductor = p_cedula
      AND p_desde <= p_hasta
      AND s.fecha_inicio_vigencia <= p_hasta
      AND (s.fecha_fin_vigencia IS NULL OR s.fecha_fin_vigencia >= p_desde)

    ORDER BY 3 DESC, 1, 2;
$$;

-- FUNCIÓN fn_ingresos_propietario: consulta ingresos propietario.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_ingresos_propietario(
    p_cedula text,
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    tipo_equipo text,
    placa text,
    origen text,
    id_registro integer,
    fecha_pago timestamptz,
    valor numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'tractocamion'::text,
           t.placa,
           p.origen,
           p.id_registro,
           p.fecha_pago,
           p.valor
    FROM public.tractocamion t
    CROSS JOIN LATERAL public.fn_pagos_tractocamion(t.placa) p
    WHERE t.cedula_propietario = p_cedula
      AND (p.fecha_pago AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta

    UNION ALL

    SELECT 'semirremolque',
           s.placa,
           p.origen,
           p.id_registro,
           p.fecha_pago,
           p.valor
    FROM public.semirremolque s
    CROSS JOIN LATERAL public.fn_pagos_semirremolque(s.placa) p
    WHERE s.cedula_propietario = p_cedula
      AND (p.fecha_pago AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta

    ORDER BY 5 DESC, 1, 2, 3, 4;
$$;

-- FUNCIÓN fn_manifiestos_conductor: consulta manifiestos conductor.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_manifiestos_conductor(p_cedula text)
RETURNS TABLE (
    mes date,
    estado text,
    cantidad_manifiestos bigint
)
LANGUAGE sql
STABLE
AS $$
    SELECT date_trunc(
               'month', m.fecha_creacion AT TIME ZONE 'America/Bogota'
           )::date,
           m.estado_manifiesto,
           count(*)
    FROM public.manifiesto m
    WHERE m.cedula_conductor = p_cedula
    GROUP BY 1, 2
    ORDER BY 1 DESC NULLS LAST, 2;
$$;

-- FUNCIÓN fn_utilizacion_equipos: consulta utilizacion equipos.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_utilizacion_equipos(
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    tipo_equipo text,
    placa text,
    cantidad_manifiestos bigint,
    horas_ocupacion numeric
)
LANGUAGE sql
STABLE
AS $$
    WITH periodo AS (
        SELECT p_desde::timestamp AT TIME ZONE 'America/Bogota' AS inicio,
               (p_hasta + 1)::timestamp AT TIME ZONE 'America/Bogota' AS fin
        WHERE p_desde <= p_hasta
    ),
    viajes AS (
        SELECT m.placa_tractocamion,
               m.placa_semirremolque,
               GREATEST(m.fecha_inicio, p.inicio) AS inicio,
               LEAST(COALESCE(m.fecha_finalizacion, CURRENT_TIMESTAMP), p.fin) AS fin
        FROM public.manifiesto m
        CROSS JOIN periodo p
        WHERE m.fecha_inicio IS NOT NULL
    ),
    equipos AS (
        SELECT 'tractocamion'::text AS tipo, placa_tractocamion AS placa, inicio, fin
        FROM viajes
        UNION ALL
        SELECT 'semirremolque', placa_semirremolque, inicio, fin
        FROM viajes
    ),
    ocupacion AS (
        SELECT e.tipo,
               e.placa,
               count(*) AS cantidad,
               range_agg(tstzrange(e.inicio, e.fin, '[)')) AS intervalos
        FROM equipos e
        WHERE e.inicio < e.fin
        GROUP BY e.tipo, e.placa
    )
    SELECT o.tipo,
           o.placa,
           o.cantidad,
           (
               SELECT sum(extract(epoch FROM (upper(r.tramo) - lower(r.tramo)))) / 3600
               FROM unnest(o.intervalos) AS r(tramo)
           )
    FROM ocupacion o
    ORDER BY o.tipo, o.placa;
$$;

-- FUNCIÓN fn_flujo_mensual: consulta flujo mensual.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_flujo_mensual(p_anio int, p_mes int)
RETURNS TABLE (
    entradas_estimadas numeric,
    salidas_pagadas numeric
)
LANGUAGE sql
STABLE
AS $$
    WITH mes AS (
        SELECT make_date(p_anio, p_mes, 1) AS inicio
    ),
    movimientos AS (
        SELECT 'entrada'::text AS tipo, p.fecha_pago, c.valor_total AS valor
        FROM public.pago_proveedor p
        JOIN public.cotizacion_solicitud c ON c.id_cotizacion = p.id_cotizacion
        WHERE p.estado_pago = 'realizado'

        UNION ALL

        SELECT 'salida', a.fecha_pago, a.valor_arriendo
        FROM public.arriendo_tractocamion a
        WHERE a.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', a.fecha_pago, a.valor_arriendo
        FROM public.arriendo_semirremolque a
        WHERE a.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', l.fecha_pago, l.valor_final
        FROM public.liquidacion_conductor l
        WHERE l.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', l.fecha_pago, l.valor_final
        FROM public.liquidacion_tractocamion l
        WHERE l.estado_pago = 'pagado'

        UNION ALL

        SELECT 'salida', l.fecha_pago, l.valor_final
        FROM public.liquidacion_semirremolque l
        WHERE l.estado_pago = 'pagado'
    )
    SELECT COALESCE(sum(m.valor) FILTER (WHERE m.tipo = 'entrada'), 0),
           COALESCE(sum(m.valor) FILTER (WHERE m.tipo = 'salida'), 0)
    FROM movimientos m
    CROSS JOIN mes
    WHERE (m.fecha_pago AT TIME ZONE 'America/Bogota')::date >= mes.inicio
      AND (m.fecha_pago AT TIME ZONE 'America/Bogota')::date
          < (mes.inicio + interval '1 month')::date;
$$;

-- FUNCIÓN fn_cargas_por_tipo: consulta cargas por tipo.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_cargas_por_tipo(
    p_desde date,
    p_hasta date
)
RETURNS TABLE (
    id_tipo_carga integer,
    codigo_carga text,
    cantidad_solicitudes bigint,
    toneladas_cotizadas numeric,
    valor_cotizado numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT t.id_tipo_carga,
           t.codigo_carga,
           count(DISTINCT s.id_solicitud),
           COALESCE(sum(c.peso_cotizado_kg), 0) / 1000,
           COALESCE(sum(c.valor_total), 0)
    FROM public.solicitud s
    JOIN public.tipo_carga t ON t.id_tipo_carga = s.id_tipo_carga
    LEFT JOIN public.cotizacion_solicitud c ON c.id_solicitud = s.id_solicitud
    WHERE (s.fecha_creacion AT TIME ZONE 'America/Bogota')::date
          BETWEEN p_desde AND p_hasta
    GROUP BY t.id_tipo_carga, t.codigo_carga
    ORDER BY t.id_tipo_carga;
$$;

-- FUNCIÓN fn_rutas_mas_utilizadas: consulta rutas mas utilizadas.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_rutas_mas_utilizadas(p_limite int)
RETURNS TABLE (
    id_ruta integer,
    cantidad_manifiestos bigint
)
LANGUAGE sql
STABLE
AS $$
    SELECT m.id_ruta, count(*)
    FROM public.manifiesto m
    GROUP BY m.id_ruta
    ORDER BY count(*) DESC, m.id_ruta
    LIMIT GREATEST(p_limite, 0);
$$;

-- FUNCIÓN fn_liquidaciones_pendientes: consulta liquidaciones pendientes.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_liquidaciones_pendientes(p_tipo text)
RETURNS TABLE (
    tipo text,
    id_liquidacion integer,
    id_manifiesto integer,
    cedula_beneficiario text,
    fecha_liquidacion timestamptz,
    valor_pendiente numeric
)
LANGUAGE sql
STABLE
AS $$
    SELECT 'conductor'::text,
           l.id_liquidacion_conductor,
           l.id_manifiesto,
           m.cedula_conductor::text,
           l.fecha_liquidacion,
           l.valor_final
    FROM public.liquidacion_conductor l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    WHERE p_tipo = 'conductor' AND l.estado_pago = 'pendiente'

    UNION ALL

    SELECT 'tractocamion',
           l.id_liquidacion_tractocamion,
           l.id_manifiesto,
           t.cedula_propietario::text,
           l.fecha_liquidacion,
           l.valor_final
    FROM public.liquidacion_tractocamion l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    JOIN public.tractocamion t ON t.placa = m.placa_tractocamion
    WHERE p_tipo = 'tractocamion' AND l.estado_pago = 'pendiente'

    UNION ALL

    SELECT 'semirremolque',
           l.id_liquidacion_semirremolque,
           l.id_manifiesto,
           s.cedula_propietario::text,
           l.fecha_liquidacion,
           l.valor_final
    FROM public.liquidacion_semirremolque l
    JOIN public.manifiesto m ON m.id_manifiesto = l.id_manifiesto
    JOIN public.semirremolque s ON s.placa = m.placa_semirremolque
    WHERE p_tipo = 'semirremolque' AND l.estado_pago = 'pendiente'

    ORDER BY 5 NULLS LAST, 1, 2;
$$;

-- FUNCIÓN fn_historial_auditoria: consulta historial auditoria.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_historial_auditoria(
    p_tabla text,
    p_id text
)
RETURNS TABLE (
    id_auditoria integer,
    id_registro text,
    operacion text,
    fecha_operacion timestamptz,
    cedula_responsable varchar,
    datos_anteriores jsonb,
    datos_nuevos jsonb
)
LANGUAGE sql
STABLE
AS $$
    WITH historial AS (
        SELECT 'usuario'::text AS tabla, a.* FROM public.audit_usuario a
        UNION ALL
        SELECT 'telefono', a.* FROM public.audit_telefono a
        UNION ALL
        SELECT 'sudo', a.* FROM public.audit_sudo a
        UNION ALL
        SELECT 'analista', a.* FROM public.audit_analista a
        UNION ALL
        SELECT 'admin', a.* FROM public.audit_admin a
        UNION ALL
        SELECT 'gerente', a.* FROM public.audit_gerente a
        UNION ALL
        SELECT 'conductor', a.* FROM public.audit_conductor a
        UNION ALL
        SELECT 'propietario', a.* FROM public.audit_propietario a
        UNION ALL
        SELECT 'gestor_rutas', a.* FROM public.audit_gestor_rutas a
        UNION ALL
        SELECT 'proveedor', a.* FROM public.audit_proveedor a
        UNION ALL
        SELECT 'bodega', a.* FROM public.audit_bodega a
        UNION ALL
        SELECT 'cotizacion_solicitud', a.* FROM public.audit_cotizacion_solicitud a
        UNION ALL
        SELECT 'ruta', a.* FROM public.audit_ruta a
        UNION ALL
        SELECT 'tipo_carga', a.* FROM public.audit_tipo_carga a
        UNION ALL
        SELECT 'salario_base', a.* FROM public.audit_salario_base a
        UNION ALL
        SELECT 'tractocamion', a.* FROM public.audit_tractocamion a
        UNION ALL
        SELECT 'semirremolque', a.* FROM public.audit_semirremolque a
        UNION ALL
        SELECT 'arriendo_tractocamion', a.* FROM public.audit_arriendo_tractocamion a
        UNION ALL
        SELECT 'arriendo_semirremolque', a.* FROM public.audit_arriendo_semirremolque a
        UNION ALL
        SELECT 'manifiesto', a.* FROM public.audit_manifiesto a
        UNION ALL
        SELECT 'liquidacion_conductor', a.* FROM public.audit_liquidacion_conductor a
        UNION ALL
        SELECT 'liquidacion_tractocamion', a.* FROM public.audit_liquidacion_tractocamion a
        UNION ALL
        SELECT 'liquidacion_semirremolque', a.* FROM public.audit_liquidacion_semirremolque a
        UNION ALL
        SELECT 'multa',
               a.id_auditoria,
               a.id_multa::text,
               a.operacion,
               a.fecha_operacion,
               a.cedula_responsable,
               a.datos_anteriores,
               a.datos_nuevos
        FROM public.audit_multa a
    )
    SELECT h.id_auditoria,
           h.id_registro,
           h.operacion,
           h.fecha_operacion,
           h.cedula_responsable,
           h.datos_anteriores,
           h.datos_nuevos
    FROM historial h
    WHERE h.tabla = p_tabla AND h.id_registro = p_id
    ORDER BY h.fecha_operacion NULLS LAST, h.id_auditoria;
$$;

-- FUNCIÓN fn_solicitudes_bodega: consulta solicitudes bodega.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_solicitudes_bodega(p_id_bodega int)
RETURNS TABLE (
    id_solicitud integer,
    estado_solicitud text,
    id_cotizacion integer,
    estado_cotizacion text,
    id_pago_proveedor integer,
    estado_pago text
)
LANGUAGE sql
STABLE
AS $$
    SELECT s.id_solicitud,
           s.estado_solicitud,
           c.id_cotizacion,
           c.estado_cotizacion,
           p.id_pago_proveedor,
           p.estado_pago
    FROM public.solicitud s
    LEFT JOIN public.cotizacion_solicitud c ON c.id_solicitud = s.id_solicitud
    LEFT JOIN public.pago_proveedor p ON p.id_cotizacion = c.id_cotizacion
    WHERE s.id_bodega_origen = p_id_bodega
    ORDER BY s.id_solicitud, c.id_cotizacion;
$$;

-- FUNCIÓN fn_estadisticas_proveedor: consulta estadisticas proveedor.
-- Se ejecuta al invocarla con SELECT; conserva los permisos y RLS del llamador.
-- Los bloques SELECT filtran las referencias de entrada y agrupan o relacionan sus datos.
CREATE OR REPLACE FUNCTION public.fn_estadisticas_proveedor(p_nit text)
RETURNS TABLE (
    cantidad_solicitudes bigint,
    cantidad_cotizaciones bigint,
    cantidad_pagos bigint,
    cantidad_manifiestos bigint
)
LANGUAGE sql
STABLE
AS $$
    SELECT count(DISTINCT s.id_solicitud),
           count(DISTINCT c.id_cotizacion),
           count(DISTINCT p.id_pago_proveedor),
           count(DISTINCT m.id_manifiesto)
    FROM public.bodega b
    LEFT JOIN public.solicitud s ON s.id_bodega_origen = b.id_bodega
    LEFT JOIN public.cotizacion_solicitud c ON c.id_solicitud = s.id_solicitud
    LEFT JOIN public.pago_proveedor p
        ON p.id_cotizacion = c.id_cotizacion
       AND p.nit_proveedor = b.nit_proveedor
    LEFT JOIN public.manifiesto m ON m.id_pago_proveedor = p.id_pago_proveedor
    WHERE b.nit_proveedor = p_nit;
$$;
