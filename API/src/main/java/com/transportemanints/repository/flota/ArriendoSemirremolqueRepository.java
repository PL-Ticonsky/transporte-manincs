package com.transportemanints.repository.flota;

import com.transportemanints.model.flota.ArriendoSemirremolque;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class ArriendoSemirremolqueRepository extends JdbcEntityRepository<ArriendoSemirremolque> {
    private static final String SELECT = "SELECT id_arriendo_semirremolque, placa_semirremolque, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago FROM arriendo_semirremolque";
    private static final String WHERE = "id_arriendo_semirremolque = ?";
    private static final String ORDER = "id_arriendo_semirremolque";
    private static final RowMapper<ArriendoSemirremolque> MAPPER = (rs, n) -> {
        ArriendoSemirremolque row = new ArriendoSemirremolque();
        row.setIdArriendoSemirremolque(rs.getObject("id_arriendo_semirremolque", Integer.class));
        row.setPlacaSemirremolque(rs.getString("placa_semirremolque"));
        row.setValorArriendo(rs.getBigDecimal("valor_arriendo"));
        row.setPeriodicidad(rs.getString("periodicidad"));
        row.setFechaInicio(rs.getObject("fecha_inicio", LocalDate.class));
        row.setFechaFin(rs.getObject("fecha_fin", LocalDate.class));
        row.setFechaPago(rs.getObject("fecha_pago", OffsetDateTime.class));
        row.setEstadoPago(rs.getString("estado_pago"));
        return row;
    };

    public ArriendoSemirremolqueRepository(JdbcTemplate jdbc) {
        super(jdbc, "arriendo_semirremolque", "/arriendos-semirremolque", ArriendoSemirremolque.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public ArriendoSemirremolque save(ArriendoSemirremolque row) {
        return jdbc.queryForObject("INSERT INTO arriendo_semirremolque (placa_semirremolque, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago) VALUES (?, ?, ?, ?, ?, ?, ?) RETURNING id_arriendo_semirremolque, placa_semirremolque, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago", MAPPER, row.getPlacaSemirremolque(), row.getValorArriendo(), row.getPeriodicidad(), row.getFechaInicio(), row.getFechaFin(), row.getFechaPago(), row.getEstadoPago());
    }

    @Override
    public java.util.Optional<ArriendoSemirremolque> update(ArriendoSemirremolque row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("placa_semirremolque")) { columns.add("placa_semirremolque = ?"); values.add(row.getPlacaSemirremolque()); }
        if (allowed.contains("valor_arriendo")) { columns.add("valor_arriendo = ?"); values.add(row.getValorArriendo()); }
        if (allowed.contains("periodicidad")) { columns.add("periodicidad = ?"); values.add(row.getPeriodicidad()); }
        if (allowed.contains("fecha_inicio")) { columns.add("fecha_inicio = ?"); values.add(row.getFechaInicio()); }
        if (allowed.contains("fecha_fin")) { columns.add("fecha_fin = ?"); values.add(row.getFechaFin()); }
        if (allowed.contains("fecha_pago")) { columns.add("fecha_pago = ?"); values.add(row.getFechaPago()); }
        if (allowed.contains("estado_pago")) { columns.add("estado_pago = ?"); values.add(row.getEstadoPago()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE arriendo_semirremolque SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_arriendo_semirremolque, placa_semirremolque, valor_arriendo, periodicidad, fecha_inicio, fecha_fin, fecha_pago, estado_pago", MAPPER, values.toArray()).stream().findFirst();
    }
}
