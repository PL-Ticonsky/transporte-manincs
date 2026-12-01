package com.transportemanints.repository.identidad;

import com.transportemanints.model.identidad.Gerente;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class GerenteRepository extends JdbcEntityRepository<Gerente> {
    private static final String SELECT = "SELECT cedula, fecha_vinculacion, estado_vinculacion FROM gerente";
    private static final String WHERE = "cedula = ?";
    private static final String ORDER = "cedula";
    private static final RowMapper<Gerente> MAPPER = (rs, n) -> {
        Gerente row = new Gerente();
        row.setCedula(rs.getString("cedula"));
        row.setFechaVinculacion(rs.getObject("fecha_vinculacion", OffsetDateTime.class));
        row.setEstadoVinculacion(rs.getString("estado_vinculacion"));
        return row;
    };

    public GerenteRepository(JdbcTemplate jdbc) {
        super(jdbc, "gerente", "/gerentes", Gerente.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Gerente save(Gerente row) {
        return jdbc.queryForObject("INSERT INTO gerente (cedula, fecha_vinculacion, estado_vinculacion) VALUES (?, ?, ?) RETURNING cedula, fecha_vinculacion, estado_vinculacion", MAPPER, row.getCedula(), row.getFechaVinculacion(), row.getEstadoVinculacion());
    }

    @Override
    public java.util.Optional<Gerente> update(Gerente row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("fecha_vinculacion")) { columns.add("fecha_vinculacion = ?"); values.add(row.getFechaVinculacion()); }
        if (allowed.contains("estado_vinculacion")) { columns.add("estado_vinculacion = ?"); values.add(row.getEstadoVinculacion()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE gerente SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING cedula, fecha_vinculacion, estado_vinculacion", MAPPER, values.toArray()).stream().findFirst();
    }
}
