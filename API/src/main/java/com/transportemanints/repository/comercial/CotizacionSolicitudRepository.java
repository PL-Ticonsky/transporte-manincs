package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.CotizacionSolicitud;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class CotizacionSolicitudRepository extends JdbcEntityRepository<CotizacionSolicitud> {
    private static final String SELECT = "SELECT id_cotizacion, id_solicitud, cedula_analista, tarifa_kg_km, peso_cotizado_kg, distancia_estimada_km, duracion_estimada_horas, valor_total, fecha_cotizacion, fecha_vencimiento, estado_cotizacion FROM cotizacion_solicitud";
    private static final String WHERE = "id_cotizacion = ?";
    private static final String ORDER = "id_cotizacion";
    private static final RowMapper<CotizacionSolicitud> MAPPER = (rs, n) -> {
        CotizacionSolicitud row = new CotizacionSolicitud();
        row.setIdCotizacion(rs.getObject("id_cotizacion", Integer.class));
        row.setIdSolicitud(rs.getObject("id_solicitud", Integer.class));
        row.setCedulaAnalista(rs.getString("cedula_analista"));
        row.setTarifaKgKm(rs.getBigDecimal("tarifa_kg_km"));
        row.setPesoCotizadoKg(rs.getBigDecimal("peso_cotizado_kg"));
        row.setDistanciaEstimadaKm(rs.getBigDecimal("distancia_estimada_km"));
        row.setDuracionEstimadaHoras(rs.getBigDecimal("duracion_estimada_horas"));
        row.setValorTotal(rs.getBigDecimal("valor_total"));
        row.setFechaCotizacion(rs.getObject("fecha_cotizacion", OffsetDateTime.class));
        row.setFechaVencimiento(rs.getObject("fecha_vencimiento", OffsetDateTime.class));
        row.setEstadoCotizacion(rs.getString("estado_cotizacion"));
        return row;
    };

    public CotizacionSolicitudRepository(JdbcTemplate jdbc) {
        super(jdbc, "cotizacion_solicitud", "/cotizaciones", CotizacionSolicitud.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public CotizacionSolicitud save(CotizacionSolicitud row) {
        return jdbc.queryForObject("INSERT INTO cotizacion_solicitud (id_solicitud, cedula_analista, tarifa_kg_km, peso_cotizado_kg, distancia_estimada_km, duracion_estimada_horas, valor_total, fecha_cotizacion, fecha_vencimiento, estado_cotizacion) VALUES (?, ?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), ?, COALESCE(?, 'emitida')) RETURNING id_cotizacion, id_solicitud, cedula_analista, tarifa_kg_km, peso_cotizado_kg, distancia_estimada_km, duracion_estimada_horas, valor_total, fecha_cotizacion, fecha_vencimiento, estado_cotizacion", MAPPER, row.getIdSolicitud(), row.getCedulaAnalista(), row.getTarifaKgKm(), row.getPesoCotizadoKg(), row.getDistanciaEstimadaKm(), row.getDuracionEstimadaHoras(), row.getValorTotal(), row.getFechaCotizacion(), row.getFechaVencimiento(), row.getEstadoCotizacion());
    }

    @Override
    public java.util.Optional<CotizacionSolicitud> update(CotizacionSolicitud row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_solicitud")) { columns.add("id_solicitud = ?"); values.add(row.getIdSolicitud()); }
        if (allowed.contains("cedula_analista")) { columns.add("cedula_analista = ?"); values.add(row.getCedulaAnalista()); }
        if (allowed.contains("tarifa_kg_km")) { columns.add("tarifa_kg_km = ?"); values.add(row.getTarifaKgKm()); }
        if (allowed.contains("peso_cotizado_kg")) { columns.add("peso_cotizado_kg = ?"); values.add(row.getPesoCotizadoKg()); }
        if (allowed.contains("distancia_estimada_km")) { columns.add("distancia_estimada_km = ?"); values.add(row.getDistanciaEstimadaKm()); }
        if (allowed.contains("duracion_estimada_horas")) { columns.add("duracion_estimada_horas = ?"); values.add(row.getDuracionEstimadaHoras()); }
        if (allowed.contains("valor_total")) { columns.add("valor_total = ?"); values.add(row.getValorTotal()); }
        if (allowed.contains("fecha_cotizacion")) { columns.add("fecha_cotizacion = ?"); values.add(row.getFechaCotizacion()); }
        if (allowed.contains("fecha_vencimiento")) { columns.add("fecha_vencimiento = ?"); values.add(row.getFechaVencimiento()); }
        if (allowed.contains("estado_cotizacion")) { columns.add("estado_cotizacion = ?"); values.add(row.getEstadoCotizacion()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE cotizacion_solicitud SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_cotizacion, id_solicitud, cedula_analista, tarifa_kg_km, peso_cotizado_kg, distancia_estimada_km, duracion_estimada_horas, valor_total, fecha_cotizacion, fecha_vencimiento, estado_cotizacion", MAPPER, values.toArray()).stream().findFirst();
    }
}
