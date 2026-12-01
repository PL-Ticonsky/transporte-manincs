package com.transportemanints.repository.identidad;

import com.transportemanints.model.identidad.Propietario;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class PropietarioRepository extends JdbcEntityRepository<Propietario> {
    private static final String SELECT = "SELECT cedula, fecha_registro FROM propietario";
    private static final String WHERE = "cedula = ?";
    private static final String ORDER = "cedula";
    private static final RowMapper<Propietario> MAPPER = (rs, n) -> {
        Propietario row = new Propietario();
        row.setCedula(rs.getString("cedula"));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        return row;
    };

    public PropietarioRepository(JdbcTemplate jdbc) {
        super(jdbc, "propietario", "/propietarios", Propietario.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Propietario save(Propietario row) {
        return jdbc.queryForObject("INSERT INTO propietario (cedula, fecha_registro) VALUES (?, COALESCE(?, CURRENT_TIMESTAMP)) RETURNING cedula, fecha_registro", MAPPER, row.getCedula(), row.getFechaRegistro());
    }

    @Override
    public java.util.Optional<Propietario> update(Propietario row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE propietario SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING cedula, fecha_registro", MAPPER, values.toArray()).stream().findFirst();
    }
}
