-- R5. Consulta usada por GET /reportes/rutas (JdbcTemplate usa LIMIT ?).
-- La subconsulta correlacionada cuenta los segmentos de cada ruta visible.
-- WHERE enlaza el segmento con la fila exterior; RLS limita ambas tablas.
SELECT r.id_ruta,r.estado_ruta,
       (SELECT count(*) FROM public.ruta_segmento s WHERE s.id_ruta=r.id_ruta) AS segmentos
FROM public.ruta r ORDER BY r.id_ruta LIMIT 100;

-- R6. GET /reportes/disponibilidad consulta esta vista con los JOIN comerciales.
-- Su definición y control por session_user están en API/sql/03_soporte_backend.sql.
SELECT id_manifiesto,placa_tractocamion,cedula_conductor,fecha_inicio,fecha_finalizacion
FROM public.disponibilidad_manifiestos ORDER BY id_manifiesto LIMIT 100;
