package com.transportemanints.repository.territorio;

import com.transportemanints.model.territorio.Municipio;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class MunicipioRepository extends JdbcEntityRepository<Municipio> {
    private static final String SELECT = "SELECT id_municipio, nombre, id_departamento FROM municipio";
    private static final String WHERE = "id_municipio = ?";
    private static final String ORDER = "id_municipio";
    private static final RowMapper<Municipio> MAPPER = (rs, n) -> {
        Municipio row = new Municipio();
        row.setIdMunicipio(rs.getObject("id_municipio", Integer.class));
        row.setNombre(rs.getString("nombre"));
        row.setIdDepartamento(rs.getObject("id_departamento", Integer.class));
        return row;
    };

    public MunicipioRepository(JdbcTemplate jdbc) {
        super(jdbc, "municipio", "/municipios", Municipio.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Municipio save(Municipio row) {
        return jdbc.queryForObject("INSERT INTO municipio (nombre, id_departamento) VALUES (?, ?) RETURNING id_municipio, nombre, id_departamento", MAPPER, row.getNombre(), row.getIdDepartamento());
    }

    @Override
    public java.util.Optional<Municipio> update(Municipio row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("nombre")) { columns.add("nombre = ?"); values.add(row.getNombre()); }
        if (allowed.contains("id_departamento")) { columns.add("id_departamento = ?"); values.add(row.getIdDepartamento()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE municipio SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_municipio, nombre, id_departamento", MAPPER, values.toArray()).stream().findFirst();
    }
}
