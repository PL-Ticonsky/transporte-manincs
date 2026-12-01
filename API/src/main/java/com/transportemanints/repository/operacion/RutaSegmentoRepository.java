package com.transportemanints.repository.operacion;

import com.transportemanints.model.operacion.RutaSegmento;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class RutaSegmentoRepository extends JdbcEntityRepository<RutaSegmento> {
    private static final String SELECT = "SELECT id_ruta, orden_segmento, id_carretera_neo4j, distancia_segmento_km, tiempo_estimado_min, costo_estimado_segmento FROM ruta_segmento";
    private static final String WHERE = "id_ruta = ? AND orden_segmento = ?";
    private static final String ORDER = "id_ruta, orden_segmento";
    private static final RowMapper<RutaSegmento> MAPPER = (rs, n) -> {
        RutaSegmento row = new RutaSegmento();
        row.setIdRuta(rs.getObject("id_ruta", Integer.class));
        row.setOrdenSegmento(rs.getObject("orden_segmento", Integer.class));
        row.setIdCarreteraNeo4j(rs.getString("id_carretera_neo4j"));
        row.setDistanciaSegmentoKm(rs.getBigDecimal("distancia_segmento_km"));
        row.setTiempoEstimadoMin(rs.getBigDecimal("tiempo_estimado_min"));
        row.setCostoEstimadoSegmento(rs.getBigDecimal("costo_estimado_segmento"));
        return row;
    };

    public RutaSegmentoRepository(JdbcTemplate jdbc) {
        super(jdbc, "ruta_segmento", "/segmentos-ruta", RutaSegmento.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public RutaSegmento save(RutaSegmento row) {
        return jdbc.queryForObject("INSERT INTO ruta_segmento (id_ruta, orden_segmento, id_carretera_neo4j, distancia_segmento_km, tiempo_estimado_min, costo_estimado_segmento) VALUES (?, ?, ?, ?, ?, ?) RETURNING id_ruta, orden_segmento, id_carretera_neo4j, distancia_segmento_km, tiempo_estimado_min, costo_estimado_segmento", MAPPER, row.getIdRuta(), row.getOrdenSegmento(), row.getIdCarreteraNeo4j(), row.getDistanciaSegmentoKm(), row.getTiempoEstimadoMin(), row.getCostoEstimadoSegmento());
    }

    @Override
    public java.util.Optional<RutaSegmento> update(RutaSegmento row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_carretera_neo4j")) { columns.add("id_carretera_neo4j = ?"); values.add(row.getIdCarreteraNeo4j()); }
        if (allowed.contains("distancia_segmento_km")) { columns.add("distancia_segmento_km = ?"); values.add(row.getDistanciaSegmentoKm()); }
        if (allowed.contains("tiempo_estimado_min")) { columns.add("tiempo_estimado_min = ?"); values.add(row.getTiempoEstimadoMin()); }
        if (allowed.contains("costo_estimado_segmento")) { columns.add("costo_estimado_segmento = ?"); values.add(row.getCostoEstimadoSegmento()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE ruta_segmento SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_ruta, orden_segmento, id_carretera_neo4j, distancia_segmento_km, tiempo_estimado_min, costo_estimado_segmento", MAPPER, values.toArray()).stream().findFirst();
    }
}
