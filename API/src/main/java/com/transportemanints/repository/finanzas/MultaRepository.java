package com.transportemanints.repository.finanzas;

import com.transportemanints.model.finanzas.Multa;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class MultaRepository extends JdbcEntityRepository<Multa> {
    private static final String SELECT = "SELECT id_multa, cedula_usuario, numero_referencia, descripcion, valor_multa, fecha_imposicion, fecha_vencimiento, fecha_pago, estado_multa, fecha_registro FROM multa";
    private static final String WHERE = "id_multa = ?";
    private static final String ORDER = "id_multa";
    private static final RowMapper<Multa> MAPPER = (rs, n) -> {
        Multa row = new Multa();
        row.setIdMulta(rs.getObject("id_multa", Integer.class));
        row.setCedulaUsuario(rs.getString("cedula_usuario"));
        row.setNumeroReferencia(rs.getString("numero_referencia"));
        row.setDescripcion(rs.getString("descripcion"));
        row.setValorMulta(rs.getBigDecimal("valor_multa"));
        row.setFechaImposicion(rs.getObject("fecha_imposicion", LocalDate.class));
        row.setFechaVencimiento(rs.getObject("fecha_vencimiento", LocalDate.class));
        row.setFechaPago(rs.getObject("fecha_pago", OffsetDateTime.class));
        row.setEstadoMulta(rs.getString("estado_multa"));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        return row;
    };

    public MultaRepository(JdbcTemplate jdbc) {
        super(jdbc, "multa", "/multas", Multa.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Multa save(Multa row) {
        return jdbc.queryForObject("INSERT INTO multa (cedula_usuario, numero_referencia, descripcion, valor_multa, fecha_imposicion, fecha_vencimiento, fecha_pago, estado_multa, fecha_registro) VALUES (?, ?, ?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP)) RETURNING id_multa, cedula_usuario, numero_referencia, descripcion, valor_multa, fecha_imposicion, fecha_vencimiento, fecha_pago, estado_multa, fecha_registro", MAPPER, row.getCedulaUsuario(), row.getNumeroReferencia(), row.getDescripcion(), row.getValorMulta(), row.getFechaImposicion(), row.getFechaVencimiento(), row.getFechaPago(), row.getEstadoMulta(), row.getFechaRegistro());
    }

    @Override
    public java.util.Optional<Multa> update(Multa row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("cedula_usuario")) { columns.add("cedula_usuario = ?"); values.add(row.getCedulaUsuario()); }
        if (allowed.contains("numero_referencia")) { columns.add("numero_referencia = ?"); values.add(row.getNumeroReferencia()); }
        if (allowed.contains("descripcion")) { columns.add("descripcion = ?"); values.add(row.getDescripcion()); }
        if (allowed.contains("valor_multa")) { columns.add("valor_multa = ?"); values.add(row.getValorMulta()); }
        if (allowed.contains("fecha_imposicion")) { columns.add("fecha_imposicion = ?"); values.add(row.getFechaImposicion()); }
        if (allowed.contains("fecha_vencimiento")) { columns.add("fecha_vencimiento = ?"); values.add(row.getFechaVencimiento()); }
        if (allowed.contains("fecha_pago")) { columns.add("fecha_pago = ?"); values.add(row.getFechaPago()); }
        if (allowed.contains("estado_multa")) { columns.add("estado_multa = ?"); values.add(row.getEstadoMulta()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE multa SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_multa, cedula_usuario, numero_referencia, descripcion, valor_multa, fecha_imposicion, fecha_vencimiento, fecha_pago, estado_multa, fecha_registro", MAPPER, values.toArray()).stream().findFirst();
    }
}
