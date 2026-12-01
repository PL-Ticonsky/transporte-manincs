package com.transportemanints.repository.territorio;

import com.transportemanints.model.territorio.Departamento;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class DepartamentoRepository extends JdbcEntityRepository<Departamento> {
    private static final String SELECT = "SELECT id_departamento, nombre FROM departamento";
    private static final String WHERE = "id_departamento = ?";
    private static final String ORDER = "id_departamento";
    private static final RowMapper<Departamento> MAPPER = (rs, n) -> {
        Departamento row = new Departamento();
        row.setIdDepartamento(rs.getObject("id_departamento", Integer.class));
        row.setNombre(rs.getString("nombre"));
        return row;
    };

    public DepartamentoRepository(JdbcTemplate jdbc) {
        super(jdbc, "departamento", "/departamentos", Departamento.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Departamento save(Departamento row) {
        return jdbc.queryForObject("INSERT INTO departamento (nombre) VALUES (?) RETURNING id_departamento, nombre", MAPPER, row.getNombre());
    }

    @Override
    public java.util.Optional<Departamento> update(Departamento row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("nombre")) { columns.add("nombre = ?"); values.add(row.getNombre()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE departamento SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_departamento, nombre", MAPPER, values.toArray()).stream().findFirst();
    }
}
