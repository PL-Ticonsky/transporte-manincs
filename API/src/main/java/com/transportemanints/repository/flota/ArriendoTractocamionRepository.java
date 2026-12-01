package com.transportemanints.repository.flota;

import com.transportemanints.model.flota.ArriendoTractocamion;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class ArriendoTractocamionRepository extends JdbcEntityRepository<ArriendoTractocamion> {
    private static final String SELECT = "SELECT id_arriendo_tractocamion, placa_tractocamion, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago FROM arriendo_tractocamion";
    private static final String WHERE = "id_arriendo_tractocamion = ?";
    private static final String ORDER = "id_arriendo_tractocamion";
    private static final RowMapper<ArriendoTractocamion> MAPPER = (rs, n) -> {
        ArriendoTractocamion row = new ArriendoTractocamion();
        row.setIdArriendoTractocamion(rs.getObject("id_arriendo_tractocamion", Integer.class));
        row.setPlacaTractocamion(rs.getString("placa_tractocamion"));
        row.setValorArriendo(rs.getBigDecimal("valor_arriendo"));
        row.setPeriodicidad(rs.getString("periodicidad"));
        row.setFechaInicio(rs.getObject("fecha_inicio", LocalDate.class));
        row.setFechaFin(rs.getObject("fecha_fin", LocalDate.class));
        row.setFechaPago(rs.getObject("fecha_pago", OffsetDateTime.class));
        row.setEstadoPago(rs.getString("estado_pago"));
        return row;
    };

    public ArriendoTractocamionRepository(JdbcTemplate jdbc) {
        super(jdbc, "arriendo_tractocamion", "/arriendos-tractocamion", ArriendoTractocamion.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public ArriendoTractocamion save(ArriendoTractocamion row) {
        return jdbc.queryForObject("INSERT INTO arriendo_tractocamion (placa_tractocamion, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago) VALUES (?, ?, ?, ?, ?, ?, ?) RETURNING id_arriendo_tractocamion, placa_tractocamion, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago", MAPPER, row.getPlacaTractocamion(), row.getValorArriendo(), row.getPeriodicidad(), row.getFechaInicio(), row.getFechaFin(), row.getFechaPago(), row.getEstadoPago());
    }

    @Override
    public java.util.Optional<ArriendoTractocamion> update(ArriendoTractocamion row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("placa_tractocamion")) { columns.add("placa_tractocamion = ?"); values.add(row.getPlacaTractocamion()); }
        if (allowed.contains("valor_arriendo")) { columns.add("valor_arriendo = ?"); values.add(row.getValorArriendo()); }
        if (allowed.contains("periodicidad")) { columns.add("periodicidad = ?"); values.add(row.getPeriodicidad()); }
        if (allowed.contains("fecha_inicio")) { columns.add("fecha_inicio = ?"); values.add(row.getFechaInicio()); }
        if (allowed.contains("fecha_fin")) { columns.add("fecha_fin = ?"); values.add(row.getFechaFin()); }
        if (allowed.contains("fecha_pago")) { columns.add("fecha_pago = ?"); values.add(row.getFechaPago()); }
        if (allowed.contains("estado_pago")) { columns.add("estado_pago = ?"); values.add(row.getEstadoPago()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE arriendo_tractocamion SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_arriendo_tractocamion, placa_tractocamion, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago", MAPPER, values.toArray()).stream().findFirst();
    }
}
