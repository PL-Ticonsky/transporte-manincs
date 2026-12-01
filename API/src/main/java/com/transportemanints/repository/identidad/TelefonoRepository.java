package com.transportemanints.repository.identidad;

import com.transportemanints.model.identidad.Telefono;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class TelefonoRepository extends JdbcEntityRepository<Telefono> {
    private static final String SELECT = "SELECT telefono, codigo, cedula FROM telefono";
    private static final String WHERE = "telefono = ?";
    private static final String ORDER = "telefono";
    private static final RowMapper<Telefono> MAPPER = (rs, n) -> {
        Telefono row = new Telefono();
        row.setTelefono(rs.getString("telefono"));
        row.setCodigo(rs.getString("codigo"));
        row.setCedula(rs.getString("cedula"));
        return row;
    };

    public TelefonoRepository(JdbcTemplate jdbc) {
        super(jdbc, "telefono", "/telefonos", Telefono.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Telefono save(Telefono row) {
        return jdbc.queryForObject("INSERT INTO telefono (telefono, codigo, cedula) VALUES (?, ?, ?) RETURNING telefono, codigo, cedula", MAPPER, row.getTelefono(), row.getCodigo(), row.getCedula());
    }

    @Override
    public java.util.Optional<Telefono> update(Telefono row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("codigo")) { columns.add("codigo = ?"); values.add(row.getCodigo()); }
        if (allowed.contains("cedula")) { columns.add("cedula = ?"); values.add(row.getCedula()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE telefono SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING telefono, codigo, cedula", MAPPER, values.toArray()).stream().findFirst();
    }
}
