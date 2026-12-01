package com.transportemanints.service;

import com.transportemanints.config.IdentidadConexion;
import com.transportemanints.repository.*;
import com.transportemanints.model.comercial.*;
import com.transportemanints.model.operacion.*;
import com.transportemanints.model.finanzas.*;
import org.springframework.beans.BeanWrapperImpl;
import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;
import java.util.*;
import java.math.BigDecimal;
import java.time.*;
import java.security.*;
import java.nio.charset.StandardCharsets;
import java.util.function.Supplier;

@Service
public class TransporteService {
    private final TransaccionConReintento transactions;
    private final ReglasRepository reglas;
    private final ProcedimientosRepository procedimientos;
    private final IdempotenciaRepository idempotencia;
    private final ObjectMapper json;
    private final Map<String,JdbcEntityRepository<?>> repositories=new HashMap<>();
    public TransporteService(TransaccionConReintento transactions,ReglasRepository reglas,
            IdempotenciaRepository idempotencia,ObjectMapper json,List<JdbcEntityRepository<?>> repos,ProcedimientosRepository procedimientos) {
        this.procedimientos=procedimientos;this.transactions=transactions;this.reglas=reglas;this.idempotencia=idempotencia;this.json=json;
        for(var repo:repos)repositories.put(repo.table(),repo);
    }
    public <T> T buscar(JdbcEntityRepository<T> repo,Object... ids) {
        return repo.findById(ids).orElseThrow(ProblemaNegocio::noEncontrado);
    }
    public <T> T crear(JdbcEntityRepository<T> repo,T row,UUID key) {
        return unaVez(repo.route(),row,key,repo.type(),()->crearDentro(repo,row));
    }
    public <T> T actualizar(JdbcEntityRepository<T> repo,T row,Object... ids) {
        return transactions.ejecutar(()->{
            T old=repo.lockById(ids).orElseThrow(ProblemaNegocio::noEncontrado);
            if(old instanceof PagoProveedor p && "realizado".equals(estado(p.getEstadoPago())))
                throw ProblemaNegocio.regla("Un pago confirmado no se modifica; utiliza un proceso de reversión autorizado");
            protegerColumnas(repo,row,old);
            validar(repo.table(),row,old);
            if(row instanceof PagoProveedor p && "realizado".equals(estado(p.getEstadoPago()))) {
                int id=procedimientos.pago(p.getIdCotizacion(),p.getNitProveedor());
                return repo.findById(id).orElseThrow(ProblemaNegocio::noEncontrado);
            }
            return repo.update(row,ids).orElseThrow(ProblemaNegocio::noEncontrado);
        });
    }
    public <T> void eliminar(JdbcEntityRepository<T> repo,Object... ids) {
        transactions.ejecutar(()->{
            T old=repo.lockById(ids).orElseThrow(ProblemaNegocio::noEncontrado);
            if(old instanceof PagoProveedor p && "realizado".equals(estado(p.getEstadoPago())))
                throw ProblemaNegocio.regla("Un pago confirmado no se elimina");
            protegerReferencias(repo.table(),old,null);
            if(!repo.delete(ids))throw ProblemaNegocio.noEncontrado();
            return true;
        });
    }
    public SolicitudCotizacionCreada registrarConCotizacion(RegistroSolicitudCotizacion request,UUID key) {
        if(request==null || request.solicitud()==null || request.cotizacion()==null)throw ProblemaNegocio.regla("Se requieren solicitud y cotización");
        return unaVez("/solicitudes/con-cotizacion",request,key,SolicitudCotizacionCreada.class,()->{
            @SuppressWarnings("unchecked") var solicitudes=(JdbcEntityRepository<Solicitud>)repositories.get("solicitud");
            @SuppressWarnings("unchecked") var cotizaciones=(JdbcEntityRepository<CotizacionSolicitud>)repositories.get("cotizacion_solicitud");
            Solicitud s=crearDentro(solicitudes,request.solicitud());
            request.cotizacion().setIdSolicitud(s.getIdSolicitud());
            return new SolicitudCotizacionCreada(s,crearDentro(cotizaciones,request.cotizacion()));
        });
    }
    /** Casos de la entrega 2: cada CALL y su idempotencia comparten la transacción. */
    public Object registrarSolicitud(Solicitud value,UUID key) {
        if(value==null)throw ProblemaNegocio.regla("Se requiere la solicitud");
        return unaVez("/operaciones/solicitudes",value,key,Solicitud.class,()->{
            int id=procedimientos.solicitud(value);
            return (Solicitud)repositories.get("solicitud").findById(id).orElseThrow(ProblemaNegocio::noEncontrado);
        });
    }
    public Object crearCotizacion(CotizacionSolicitud value,UUID key) {
        if(value==null)throw ProblemaNegocio.regla("Se requiere la cotización");
        if(!IdentidadConexion.identidad().tecnico())value.setCedulaAnalista(IdentidadConexion.usuario());
        return unaVez("/operaciones/cotizaciones",value,key,CotizacionSolicitud.class,()->{
            int id=procedimientos.cotizacion(value);
            return (CotizacionSolicitud)repositories.get("cotizacion_solicitud").findById(id).orElseThrow(ProblemaNegocio::noEncontrado);
        });
    }
    public Object confirmarPago(Integer cotizacion,String proveedor,UUID key) {
        if(cotizacion==null)throw ProblemaNegocio.regla("Se requiere la cotización");
        return unaVez("/operaciones/confirmar-pago",Arrays.asList(cotizacion,proveedor),key,PagoProveedor.class,()->{
            int id=procedimientos.pago(cotizacion,proveedor);
            return (PagoProveedor)repositories.get("pago_proveedor").findById(id).orElseThrow(ProblemaNegocio::noEncontrado);
        });
    }
    private <T> T crearDentro(JdbcEntityRepository<T> repo,T row) {
        if(repo.readOnly())throw new ProblemaNegocio(403,"SOLO_LECTURA","El historial no se modifica desde la aplicación");
        validar(repo.table(),row,null);
        if(row instanceof PagoProveedor p && "realizado".equals(estado(p.getEstadoPago()))) {
            int id=procedimientos.pago(p.getIdCotizacion(),p.getNitProveedor());
            return repo.findById(id).orElseThrow(ProblemaNegocio::noEncontrado);
        }
        return repo.save(row);
    }
    private <T> T unaVez(String route,Object body,UUID supplied,Class<T> type,Supplier<T> operation) {
        UUID key=supplied==null?UUID.randomUUID():supplied;
        String hash=huella(route+"\n"+json.writeValueAsString(body));
        return transactions.ejecutar(()->{
            if(!idempotencia.reservar(key,hash)) {
                Map<String,Object> previous=idempotencia.consultar(key);
                if(!hash.equals(previous.get("huella")))throw new ProblemaNegocio(409,"CLAVE_REUTILIZADA","Esta clave de operación ya se utilizó con otros datos");
                return json.readValue((String)previous.get("respuesta"),type);
            }
            T response=operation.get();
            idempotencia.completar(key,json.writeValueAsString(response));
            return response;
        });
    }
    private String huella(String value) {
        try { return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(value.getBytes(StandardCharsets.UTF_8))); }
        catch(NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
    }
    private <T> void protegerColumnas(JdbcEntityRepository<T> repo,T row,T old) {
        var a=new BeanWrapperImpl(row);var b=new BeanWrapperImpl(old);Set<String> allowed=repo.updateColumns();
        for(var p:a.getPropertyDescriptors()) {
            String name=p.getName();if(p.getWriteMethod()==null || p.getReadMethod()==null)continue;
            String column=name.replaceAll("([a-z0-9])([A-Z])","$1_$2").toLowerCase(Locale.ROOT);
            if(repo.keyColumns().contains(column) || !allowed.contains(column) || name.equals("fechaCreacion") || name.equals("fechaRegistro")) {
                Object requested=a.getPropertyValue(name),current=b.getPropertyValue(name);
                if(requested!=null && !iguales(requested,current))throw new ProblemaNegocio(403,"COLUMNA_PROTEGIDA","No puedes modificar el campo "+name);
                a.setPropertyValue(name,current);
            }
        }
    }
    private static boolean iguales(Object a,Object b) {
        if(a instanceof BigDecimal x && b instanceof BigDecimal y)return x.compareTo(y)==0;
        if(a instanceof OffsetDateTime x && b instanceof OffsetDateTime y)return x.toInstant().equals(y.toInstant());
        return Objects.equals(a,b);
    }
    private void validar(String table,Object value,Object old) {
        if(value==null)throw ProblemaNegocio.regla("Se requieren los datos del registro");
        if(old!=null)protegerReferencias(table,old,value);
        if(value instanceof Solicitud s) {
            requerido(s.getIdBodegaOrigen(),"bodega");requerido(s.getIdTipoCarga(),"tipo de carga");requerido(s.getIdMunicipioDestino(),"destino");positivo(s.getPesoCargaKg(),"peso");
            Map<String,Object> origin=reglas.origen(s.getIdBodegaOrigen());
            exigir(Boolean.TRUE.equals(origin.get("activa"))&&Boolean.TRUE.equals(origin.get("activo")),"La bodega y su proveedor deben estar activos");
            exigir(Boolean.TRUE.equals(reglas.carga(s.getIdTipoCarga()).get("activo")),"El tipo de carga está inactivo");
        } else if(value instanceof CotizacionSolicitud c) {
            if("pagada".equals(estado(c.getEstadoCotizacion())))throw ProblemaNegocio.regla("El estado pagada se asigna al confirmar el pago");
            requerido(c.getIdSolicitud(),"solicitud");
            if(old!=null && reglas.pagosConfirmados(c.getIdCotizacion())>0)throw new ProblemaNegocio(409,"COTIZACION_PAGADA","No se modifica una cotización que ya tiene un pago confirmado");
            if(!IdentidadConexion.identidad().tecnico()) {
                if(c.getCedulaAnalista()!=null && !c.getCedulaAnalista().equals(IdentidadConexion.usuario()))throw new ProblemaNegocio(403,"IDENTIDAD_INVALIDA","La cotización debe quedar a nombre del analista autenticado");
                c.setCedulaAnalista(IdentidadConexion.usuario());
            }
            requerido(c.getCedulaAnalista(),"analista");
            Map<String,Object> s=reglas.solicitud(c.getIdSolicitud());
            c.setPesoCotizadoKg((BigDecimal)s.get("peso_carga_kg"));
            if(c.getTarifaKgKm()==null)c.setTarifaKgKm((BigDecimal)reglas.carga((Integer)s.get("id_tipo_carga")).get("precio_kg_km"));
            positivo(c.getTarifaKgKm(),"tarifa");positivo(c.getDistanciaEstimadaKm(),"distancia");positivo(c.getPesoCotizadoKg(),"peso cotizado");
            if(c.getDuracionEstimadaHoras()!=null)positivo(c.getDuracionEstimadaHoras(),"duración");
            c.setValorTotal(c.getTarifaKgKm().multiply(c.getDistanciaEstimadaKm()).multiply(c.getPesoCotizadoKg()));
        } else if(value instanceof PagoProveedor p) {
            requerido(p.getIdCotizacion(),"cotización");
            Map<String,Object> quote=reglas.cotizacion(p.getIdCotizacion());Map<String,Object> request=reglas.solicitud((Integer)quote.get("id_solicitud"));
            String provider=(String)reglas.origen((Integer)request.get("id_bodega_origen")).get("nit_proveedor");
            exigir(p.getNitProveedor()==null || provider.equals(p.getNitProveedor()),"El proveedor no coincide con la bodega de la solicitud");p.setNitProveedor(provider);
            if("realizado".equals(estado(p.getEstadoPago()))) {
                exigir("aceptada".equals(estado(quote.get("estado_cotizacion"))),"Solo se paga una cotización aceptada");
                if(p.getFechaPago()==null)p.setFechaPago(OffsetDateTime.now());
            }
        } else if(value instanceof Manifiesto m) validarManifiesto(m);
        else if(value instanceof LiquidacionConductor || value instanceof LiquidacionTractocamion || value instanceof LiquidacionSemirremolque) validarLiquidacion(value,old);
        else if(value instanceof SalarioBase s) {
            requerido(s.getCedulaConductor(),"conductor");requerido(s.getFechaInicioVigencia(),"inicio de vigencia");
            exigir(reglas.vigenciasSalario(s.getCedulaConductor(),s.getFechaInicioVigencia(),s.getFechaFinVigencia(),s.getIdSalario())==0,"Hay otra vigencia salarial que se superpone");
        }
    }
    private void validarManifiesto(Manifiesto m) {
        requerido(m.getIdPagoProveedor(),"pago");requerido(m.getIdRuta(),"ruta");requerido(m.getCedulaConductor(),"conductor");requerido(m.getPlacaTractocamion(),"tractocamión");requerido(m.getPlacaSemirremolque(),"semirremolque");
        if(!IdentidadConexion.identidad().tecnico()) {
            if(m.getCedulaAdmin()!=null && !m.getCedulaAdmin().equals(IdentidadConexion.usuario()))throw new ProblemaNegocio(403,"IDENTIDAD_INVALIDA","El manifiesto debe quedar a nombre del administrador autenticado");
            m.setCedulaAdmin(IdentidadConexion.usuario());
        }
        requerido(m.getCedulaAdmin(),"administrador");requerido(m.getFechaInicio(),"fecha de inicio");
        Map<String,Object> pago=reglas.pago(m.getIdPagoProveedor());
        exigir("realizado".equals(estado(pago.get("estado_pago"))) && pago.get("fecha_pago")!=null,"El pago debe estar realizado");
        Map<String,Object> cot=reglas.cotizacion((Integer)pago.get("id_cotizacion"));Map<String,Object> sol=reglas.solicitud((Integer)cot.get("id_solicitud"));
        exigir(Objects.equals(pago.get("nit_proveedor"),reglas.origen((Integer)sol.get("id_bodega_origen")).get("nit_proveedor")),"El pago no corresponde al proveedor de la solicitud");
        exigir("disponible".equals(estado(reglas.ruta(m.getIdRuta()).get("estado_ruta"))),"La ruta no está disponible");
        var conductor=reglas.conductor(m.getCedulaConductor());
        exigir("habilitado".equals(estado(conductor.get("estado_habilitacion"))),"El conductor no está habilitado");
        Object expiryValue=conductor.get("fecha_vencimiento_licencia");
        LocalDate expiry=expiryValue instanceof java.sql.Date d?d.toLocalDate():(LocalDate)expiryValue;
        exigir(expiry!=null&&!expiry.isBefore(m.getFechaInicio().atZoneSameInstant(ZoneId.of("America/Bogota")).toLocalDate()),"La licencia no está vigente al inicio del viaje");
        var truck=reglas.tractocamion(m.getPlacaTractocamion());var trailer=reglas.semirremolque(m.getPlacaSemirremolque());
        exigir("disponible".equals(estado(truck.get("estado_operativo")))&&"disponible".equals(estado(trailer.get("estado_operativo"))),"Los equipos deben estar disponibles");
        BigDecimal weight=((BigDecimal)cot.get("peso_cotizado_kg")).max((BigDecimal)sol.get("peso_carga_kg"));
        exigir(cubre(trailer.get("capacidad_carga_kg"),weight),"La carga excede la capacidad del semirremolque");
        BigDecimal empty=(BigDecimal)trailer.get("peso_vacio_kg");requerido(empty,"peso vacío del semirremolque");
        exigir(cubre(truck.get("capacidad_arrastre_kg"),weight.add(empty)),"La carga excede el arrastre del tractocamión");
        var load=reglas.carga((Integer)sol.get("id_tipo_carga"));
        exigir(!Boolean.TRUE.equals(load.get("requiere_refrigeracion"))||Boolean.TRUE.equals(trailer.get("refrigerado")),"La carga requiere un semirremolque refrigerado");
        exigir(reglas.solapamientos(m.getIdManifiesto(),m.getPlacaTractocamion(),m.getPlacaSemirremolque(),m.getCedulaConductor(),m.getFechaInicio(),m.getFechaFinalizacion())==0,"El conductor o alguno de los equipos ya está asignado en ese intervalo");
        if("finalizado".equals(estado(m.getEstadoManifiesto()))&&m.getFechaFinalizacion()==null)m.setFechaFinalizacion(OffsetDateTime.now());
    }
    private void validarLiquidacion(Object row,Object old) {
        var b=new BeanWrapperImpl(row);Integer id=(Integer)b.getPropertyValue("idManifiesto");requerido(id,"manifiesto");
        var m=reglas.manifiesto(id);exigir("finalizado".equals(estado(m.get("estado_manifiesto")))&&m.get("fecha_finalizacion")!=null,"Solo se liquida un manifiesto finalizado");
        boolean driver=row instanceof LiquidacionConductor;
        String base=driver?"valorBaseCarga":"valorBase",pct=driver?"porcentajeConductor":"porcentajePropietario";
        BigDecimal amount;
        if(old==null)amount=(BigDecimal)reglas.cotizacion((Integer)reglas.pago((Integer)m.get("id_pago_proveedor")).get("id_cotizacion")).get("valor_total");
        else amount=(BigDecimal)new BeanWrapperImpl(old).getPropertyValue(base);
        BigDecimal percentage=(BigDecimal)b.getPropertyValue(pct);requerido(percentage,"porcentaje");
        exigir(percentage.signum()>=0&&percentage.compareTo(BigDecimal.valueOf(100))<=0,"El porcentaje debe estar entre cero y cien");
        BigDecimal commission=amount.multiply(percentage).divide(BigDecimal.valueOf(100));
        BigDecimal discount=(BigDecimal)b.getPropertyValue("descuentos");if(discount==null)discount=BigDecimal.ZERO;
        exigir(discount.signum()>=0&&discount.compareTo(commission)<=0,"El descuento no puede superar la comisión");
        b.setPropertyValue(base,amount);b.setPropertyValue("valorComision",commission);b.setPropertyValue("descuentos",discount);b.setPropertyValue("valorFinal",commission.subtract(discount));
        if(b.getPropertyValue("fechaLiquidacion")==null)b.setPropertyValue("fechaLiquidacion",OffsetDateTime.now());
        if("pagado".equals(estado(b.getPropertyValue("estadoPago")))&&b.getPropertyValue("fechaPago")==null)b.setPropertyValue("fechaPago",OffsetDateTime.now());
    }
    private void protegerReferencias(String table,Object old,Object row) {
        String fields=switch(table) {
            case "tractocamion" -> "placa,estadoOperativo,capacidadArrastreKg,capacidadQuintaRuedaKg,pesoVacioKg,diametroQuintaRuedaPulg,alturaQuintaRuedaMm";
            case "semirremolque" -> "placa,estadoOperativo,capacidadCargaKg,pesoVacioKg,refrigerado,diametroPernoReyPulg,alturaAcoplamientoMm";
            case "conductor" -> "cedula,estadoHabilitacion,fechaVencimientoLicencia";
            case "ruta","ruta_segmento" -> "idRuta";
            case "solicitud" -> "idSolicitud,pesoCargaKg,idTipoCarga,idBodegaOrigen,idMunicipioDestino";
            case "cotizacion_solicitud" -> "idCotizacion";
            case "pago_proveedor" -> "idPagoProveedor,estadoPago,idCotizacion";
            case "tipo_carga" -> "idTipoCarga,activo,requiereRefrigeracion";
            case "bodega" -> "idBodega,activa,nitProveedor";
            default -> null;
        };
        if(fields==null)return;
        var before=new BeanWrapperImpl(old);var after=row==null?null:new BeanWrapperImpl(row);String[] names=fields.split(",");
        boolean change=row==null || table.equals("ruta") || table.equals("ruta_segmento") || table.equals("cotizacion_solicitud");
        for(String name:names)if(after!=null&&!iguales(before.getPropertyValue(name),after.getPropertyValue(name)))change=true;
        if(change&&reglas.activos(table,before.getPropertyValue(names[0]))>0)throw new ProblemaNegocio(409,"RECURSO_EN_USO","Hay manifiestos activos relacionados; finalízalos o cancélalos antes de cambiar estas condiciones");
    }
    private static void requerido(Object value,String field) { if(value==null || value instanceof String s&&s.isBlank())throw ProblemaNegocio.regla("Falta "+field); }
    private static void positivo(BigDecimal value,String field) { requerido(value,field);exigir(value.signum()>0,"El valor de "+field+" debe ser positivo"); }
    private static void exigir(boolean condition,String message) { if(!condition)throw ProblemaNegocio.regla(message); }
    private static boolean cubre(Object capacity,BigDecimal weight) { return capacity instanceof BigDecimal n&&n.compareTo(weight)>=0; }
    private static String estado(Object s) { return s==null?"":s.toString().trim().toLowerCase(Locale.ROOT); }
}
