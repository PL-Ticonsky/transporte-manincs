package com.transportemanints.repository.operacion;

import com.transportemanints.model.operacion.Ruta;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class RutaRepository extends JdbcEntityRepository<Ruta> {
    private static final String SELECT = "SELECT id_ruta, id_municipio_origen, id_municipio_destino, distancia_total_km, tiempo_estimado_min, costo_estimado, fecha_calculo, algoritmo_utilizado, version_grafo, estado_ruta, geometria_json FROM ruta";
    private static final String WHERE = "id_ruta = ?";
    private static final String ORDER = "id_ruta";
    private static final RowMapper<Ruta> MAPPER = (rs, n) -> {
        Ruta row = new Ruta();
        row.setIdRuta(rs.getObject("id_ruta", Integer.class));
        row.setIdMunicipioOrigen(rs.getObject("id_municipio_origen", Integer.class));
        row.setIdMunicipioDestino(rs.getObject("id_municipio_destino", Integer.class));
        row.setDistanciaTotalKm(rs.getBigDecimal("distancia_total_km"));
        row.setTiempoEstimadoMin(rs.getBigDecimal("tiempo_estimado_min"));
        row.setCostoEstimado(rs.getBigDecimal("costo_estimado"));
        row.setFechaCalculo(rs.getObject("fecha_calculo", OffsetDateTime.class));
        row.setAlgoritmoUtilizado(rs.getString("algoritmo_utilizado"));
        row.setVersionGrafo(rs.getString("version_grafo"));
        row.setEstadoRuta(rs.getString("estado_ruta"));
        row.setGeometriaJson(rs.getString("geometria_json"));
        return row;
    };

    public RutaRepository(JdbcTemplate jdbc) {
        super(jdbc, "ruta", "/rutas", Ruta.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Ruta save(Ruta row) {
        return jdbc.queryForObject("INSERT INTO ruta (id_municipio_origen, id_municipio_destino, distancia_total_km, tiempo_estimado_min, costo_estimado, fecha_calculo, algoritmo_utilizado, version_grafo, estado_ruta, geometria_json) VALUES (?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), ?, ?, COALESCE(?, 'disponible'), ?) RETURNING id_ruta, id_municipio_origen, id_municipio_destino, distancia_total_km, tiempo_estimado_min, costo_estimado, fecha_calculo, algoritmo_utilizado, version_grafo, estado_ruta, geometria_json", MAPPER, row.getIdMunicipioOrigen(), row.getIdMunicipioDestino(), row.getDistanciaTotalKm(), row.getTiempoEstimadoMin(), row.getCostoEstimado(), row.getFechaCalculo(), row.getAlgoritmoUtilizado(), row.getVersionGrafo(), row.getEstadoRuta(), row.getGeometriaJson());
    }

    @Override
    public java.util.Optional<Ruta> update(Ruta row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_municipio_origen")) { columns.add("id_municipio_origen = ?"); values.add(row.getIdMunicipioOrigen()); }
        if (allowed.contains("id_municipio_destino")) { columns.add("id_municipio_destino = ?"); values.add(row.getIdMunicipioDestino()); }
        if (allowed.contains("distancia_total_km")) { columns.add("distancia_total_km = ?"); values.add(row.getDistanciaTotalKm()); }
        if (allowed.contains("tiempo_estimado_min")) { columns.add("tiempo_estimado_min = ?"); values.add(row.getTiempoEstimadoMin()); }
        if (allowed.contains("costo_estimado")) { columns.add("costo_estimado = ?"); values.add(row.getCostoEstimado()); }
        if (allowed.contains("fecha_calculo")) { columns.add("fecha_calculo = ?"); values.add(row.getFechaCalculo()); }
        if (allowed.contains("algoritmo_utilizado")) { columns.add("algoritmo_utilizado = ?"); values.add(row.getAlgoritmoUtilizado()); }
        if (allowed.contains("version_grafo")) { columns.add("version_grafo = ?"); values.add(row.getVersionGrafo()); }
        if (allowed.contains("estado_ruta")) { columns.add("estado_ruta = ?"); values.add(row.getEstadoRuta()); }
        if (allowed.contains("geometria_json")) { columns.add("geometria_json = ?"); values.add(row.getGeometriaJson()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE ruta SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_ruta, id_municipio_origen, id_municipio_destino, distancia_total_km, tiempo_estimado_min, costo_estimado, fecha_calculo, algoritmo_utilizado, version_grafo, estado_ruta, geometria_json", MAPPER, values.toArray()).stream().findFirst();
    }
}
