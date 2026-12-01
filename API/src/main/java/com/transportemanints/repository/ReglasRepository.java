package com.transportemanints.repository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.util.*;

@Repository
public class ReglasRepository {
    private final JdbcTemplate jdbc;
    public ReglasRepository(JdbcTemplate jdbc) { this.jdbc=jdbc; }
    public Map<String,Object> origen(Integer bodega) {
        return one("SELECT b.activa,p.activo,b.nit_proveedor FROM bodega b JOIN proveedor p ON p.nit=b.nit_proveedor WHERE b.id_bodega=?",bodega);
    }
    public Map<String,Object> carga(Integer id) { return one("SELECT activo,requiere_refrigeracion,precio_kg_km FROM tipo_carga WHERE id_tipo_carga=?",id); }
    public Map<String,Object> solicitud(Integer id) { return one("SELECT id_solicitud,id_bodega_origen,id_tipo_carga,peso_carga_kg FROM solicitud WHERE id_solicitud=?",id); }
    public Map<String,Object> cotizacion(Integer id) { return one("SELECT id_solicitud,valor_total,peso_cotizado_kg,estado_cotizacion FROM cotizacion_solicitud WHERE id_cotizacion=?",id); }
    public Map<String,Object> pago(Integer id) { return one("SELECT id_cotizacion,nit_proveedor,estado_pago,fecha_pago FROM pago_proveedor WHERE id_pago_proveedor=?",id); }
    public Map<String,Object> conductor(String cedula) { return one("SELECT estado_habilitacion,fecha_vencimiento_licencia FROM conductor WHERE cedula=?",cedula); }
    public Map<String,Object> tractocamion(String placa) { return one("SELECT estado_operativo,capacidad_arrastre_kg,capacidad_quinta_rueda_kg FROM tractocamion WHERE placa=?",placa); }
    public Map<String,Object> semirremolque(String placa) { return one("SELECT estado_operativo,capacidad_carga_kg,peso_vacio_kg,refrigerado FROM semirremolque WHERE placa=?",placa); }
    public Map<String,Object> ruta(Integer id) { return one("SELECT r.estado_ruta,(SELECT count(*) FROM ruta_segmento s WHERE s.id_ruta=r.id_ruta) AS segmentos FROM ruta r WHERE r.id_ruta=?",id); }
    public Map<String,Object> manifiesto(Integer id) { return one("SELECT id_pago_proveedor,estado_manifiesto,fecha_finalizacion FROM manifiesto WHERE id_manifiesto=?",id); }
    public int pagosConfirmados(Integer quote) { return count("SELECT count(*) FROM pago_proveedor WHERE id_cotizacion=? AND lower(estado_pago)='realizado'",quote); }
    public int solapamientos(Integer id,String truck,String trailer,String driver,OffsetDateTime start,OffsetDateTime end) {
        return count("SELECT count(*) FROM disponibilidad_manifiestos WHERE id_manifiesto<>? AND lower(coalesce(estado_manifiesto,'')) NOT IN ('finalizado','cancelado') AND (placa_tractocamion=? OR placa_semirremolque=? OR cedula_conductor=?) AND coalesce(fecha_inicio,'-infinity'::timestamptz)<coalesce(?::timestamptz,'infinity'::timestamptz) AND coalesce(fecha_finalizacion,'infinity'::timestamptz)>?::timestamptz",id==null?-1:id,truck,trailer,driver,end,start);
    }
    public int vigenciasSalario(String driver,LocalDate start,LocalDate end,Integer id) {
        return count("SELECT count(*) FROM salario_base WHERE cedula_conductor=? AND id_salario<>? AND fecha_inicio_vigencia<=coalesce(?::date,'infinity'::date) AND coalesce(fecha_fin_vigencia,'infinity'::date)>=?::date",driver,id==null?-1:id,end,start);
    }
    public int activos(String table,Object id) {
        String column=switch(table) {
            case "tractocamion" -> "placa_tractocamion";
            case "semirremolque" -> "placa_semirremolque";
            case "conductor" -> "cedula_conductor";
            case "ruta","ruta_segmento" -> "id_ruta";
            case "solicitud" -> "id_solicitud";
            case "cotizacion_solicitud" -> "id_cotizacion";
            case "pago_proveedor" -> "id_pago_proveedor";
            case "tipo_carga" -> "id_tipo_carga";
            case "bodega" -> "id_bodega_origen";
            default -> null;
        };
        if(column==null)return 0;
        return count("SELECT count(*) FROM disponibilidad_manifiestos WHERE "+column+"=? AND lower(coalesce(estado_manifiesto,'')) NOT IN ('finalizado','cancelado')",id);
    }
    private int count(String sql,Object... args) { Integer count=jdbc.queryForObject(sql,Integer.class,args);return count==null?0:count; }
    private Map<String,Object> one(String sql,Object... args) { return jdbc.queryForList(sql,args).stream().findFirst().orElseThrow(com.transportemanints.service.ProblemaNegocio::noEncontrado); }
}
