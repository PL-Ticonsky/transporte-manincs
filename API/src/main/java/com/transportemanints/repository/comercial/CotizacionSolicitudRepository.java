package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.CotizacionSolicitud;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.time.OffsetDateTime;

@Repository
public class CotizacionSolicitudRepository {

    private static final RowMapper<CotizacionSolicitud> MAPPER = (rs, rowNum) -> {
        CotizacionSolicitud c = new CotizacionSolicitud();
        c.setIdCotizacion(rs.getInt("id_cotizacion"));
        c.setIdSolicitud(rs.getObject("id_solicitud", Integer.class));
        c.setCedulaAnalista(rs.getString("cedula_analista"));
        c.setTarifaKgKm(rs.getBigDecimal("tarifa_kg_km"));
        c.setPesoCotizadoKg(rs.getBigDecimal("peso_cotizado_kg"));
        c.setDistanciaEstimadaKm(rs.getBigDecimal("distancia_estimada_km"));
        c.setDuracionEstimadaHoras(rs.getBigDecimal("duracion_estimada_horas"));
        c.setValorTotal(rs.getBigDecimal("valor_total"));
        c.setFechaCotizacion(rs.getObject("fecha_cotizacion", OffsetDateTime.class));
        c.setFechaVencimiento(rs.getObject("fecha_vencimiento", OffsetDateTime.class));
        c.setEstadoCotizacion(rs.getString("estado_cotizacion"));
        return c;
    };

    private final JdbcTemplate jdbc;
    private final NamedParameterJdbcTemplate namedJdbc;

    public CotizacionSolicitudRepository(JdbcTemplate jdbc, NamedParameterJdbcTemplate namedJdbc) {
        this.jdbc = jdbc;
        this.namedJdbc = namedJdbc;
    }

    public CotizacionSolicitud save(CotizacionSolicitud c) {
        String sql = """
                INSERT INTO cotizacion_solicitud (
                    id_solicitud, cedula_analista, tarifa_kg_km, peso_cotizado_kg,
                    distancia_estimada_km, duracion_estimada_horas, valor_total,
                    fecha_cotizacion, fecha_vencimiento, estado_cotizacion)
                VALUES (
                    :idSolicitud, :cedulaAnalista, :tarifaKgKm, :pesoCotizadoKg,
                    :distanciaEstimadaKm, :duracionEstimadaHoras, :valorTotal,
                    COALESCE(:fechaCotizacion, CURRENT_TIMESTAMP),
                    :fechaVencimiento, COALESCE(:estadoCotizacion, 'EMITIDA'))
                """;
        MapSqlParameterSource params = new MapSqlParameterSource()
                .addValue("idSolicitud", c.getIdSolicitud())
                .addValue("cedulaAnalista", c.getCedulaAnalista())
                .addValue("tarifaKgKm", c.getTarifaKgKm())
                .addValue("pesoCotizadoKg", c.getPesoCotizadoKg())
                .addValue("distanciaEstimadaKm", c.getDistanciaEstimadaKm())
                .addValue("duracionEstimadaHoras", c.getDuracionEstimadaHoras())
                .addValue("valorTotal", c.getValorTotal())
                .addValue("fechaCotizacion", c.getFechaCotizacion())
                .addValue("fechaVencimiento", c.getFechaVencimiento())
                .addValue("estadoCotizacion", c.getEstadoCotizacion());
        KeyHolder keys = new GeneratedKeyHolder();
        namedJdbc.update(sql, params, keys, new String[]{"id_cotizacion"});
        int id = keys.getKey().intValue();
        return jdbc.queryForObject("""
                SELECT id_cotizacion, id_solicitud, cedula_analista, tarifa_kg_km,
                       peso_cotizado_kg, distancia_estimada_km, duracion_estimada_horas,
                       valor_total, fecha_cotizacion, fecha_vencimiento, estado_cotizacion
                  FROM cotizacion_solicitud WHERE id_cotizacion = ?
                """, MAPPER, id);
    }
}
