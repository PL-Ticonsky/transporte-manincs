package com.transportemanints.repository;

import com.transportemanints.model.comercial.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.*;

/** CALL parametrizados; el servicio mantiene la misma conexión y transacción. */
@Repository
public class ProcedimientosRepository {
 private final JdbcTemplate jdbc;
 public ProcedimientosRepository(JdbcTemplate jdbc) { this.jdbc=jdbc; }
 public int solicitud(Solicitud s) {
  return id(jdbc.queryForMap("CALL public.sp_registrar_solicitud(?,?,?,?,?,?,?,NULL)",s.getIdBodegaOrigen(),s.getIdMunicipioDestino(),s.getIdTipoCarga(),s.getPesoCargaKg(),s.getDescripcionMercancia(),s.getFechaRecoleccionSolicitada(),s.getFechaEntregaEstimada()));
 }
 public int cotizacion(CotizacionSolicitud c) {
  return id(jdbc.queryForMap("CALL public.sp_crear_cotizacion(?,?,?,?,?,NULL)",c.getIdSolicitud(),c.getCedulaAnalista(),c.getTarifaKgKm(),c.getDistanciaEstimadaKm(),c.getDuracionEstimadaHoras()));
 }
 public int pago(Integer cotizacion,String proveedor) {
  return id(jdbc.queryForMap("CALL public.sp_confirmar_pago(?,?,NULL)",cotizacion,proveedor));
 }
 private int id(Map<String,Object> row) { return ((Number)row.get("p_id")).intValue(); }
 public List<Map<String,Object>> operaciones() {
  List<Map<String,Object>> out=new ArrayList<>();
  action(out,"solicitud","Registrar solicitud","POST","/operaciones/solicitudes","public.sp_registrar_solicitud(integer,integer,integer,numeric,text,timestamp with time zone,timestamp with time zone,integer)");
  action(out,"cotizacion","Crear cotización","POST","/operaciones/cotizaciones","public.sp_crear_cotizacion(integer,text,numeric,numeric,numeric,integer)");
  action(out,"pago","Confirmar pago","POST","/operaciones/confirmar-pago","public.sp_confirmar_pago(integer,text,integer)");
  if(Boolean.TRUE.equals(jdbc.queryForObject("SELECT has_table_privilege(current_user,'public.ruta','SELECT') AND has_table_privilege(current_user,'public.ruta_segmento','SELECT')",Boolean.class)))
   out.add(Map.of("id","rutas","nombre","Consultar rutas con segmentos","metodo","GET","ruta","/reportes/rutas"));
  if(Boolean.TRUE.equals(jdbc.queryForObject("SELECT has_table_privilege(current_user,'public.disponibilidad_manifiestos','SELECT')",Boolean.class)))
   out.add(Map.of("id","disponibilidad","nombre","Consultar disponibilidad","metodo","GET","ruta","/reportes/disponibilidad"));
  return out;
 }
 private void action(List<Map<String,Object>> out,String id,String name,String method,String route,String signature) {
  if(Boolean.TRUE.equals(jdbc.queryForObject("SELECT has_function_privilege(current_user,?,'EXECUTE')",Boolean.class,signature)))
   out.add(Map.of("id",id,"nombre",name,"metodo",method,"ruta",route));
 }
 /** Subconsulta correlacionada: cuenta los segmentos por ruta visible bajo RLS. */
 public List<Map<String,Object>> rutas(int limite) {
  return jdbc.queryForList("SELECT r.id_ruta,r.id_municipio_origen,r.id_municipio_destino,r.estado_ruta,(SELECT count(*) FROM public.ruta_segmento s WHERE s.id_ruta=r.id_ruta) AS segmentos FROM public.ruta r ORDER BY r.id_ruta LIMIT ?",limite);
 }
 /** La vista resuelve los JOIN comerciales y filtra por la identidad session_user. */
 public List<Map<String,Object>> disponibilidad(int limite) {
  return jdbc.queryForList("SELECT id_manifiesto,placa_tractocamion,placa_semirremolque,cedula_conductor,fecha_inicio,fecha_finalizacion,estado_manifiesto,peso_carga_kg,requiere_refrigeracion FROM public.disponibilidad_manifiestos ORDER BY id_manifiesto LIMIT ?",limite);
 }
}
