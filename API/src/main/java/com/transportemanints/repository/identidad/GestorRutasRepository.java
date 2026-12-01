package com.transportemanints.repository.identidad;

import com.transportemanints.model.identidad.GestorRutas;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class GestorRutasRepository extends JdbcEntityRepository<GestorRutas> {
    private static final String SELECT = "SELECT cedula, fecha_asignacion FROM gestor_rutas";
    private static final String WHERE = "cedula = ?";
    private static final String ORDER = "cedula";
    private static final RowMapper<GestorRutas> MAPPER = (rs, n) -> {
        GestorRutas row = new GestorRutas();
        row.setCedula(rs.getString("cedula"));
        row.setFechaAsignacion(rs.getObject("fecha_asignacion", OffsetDateTime.class));
        return row;
    };

    public GestorRutasRepository(JdbcTemplate jdbc) {
        super(jdbc, "gestor_rutas", "/gestores-rutas", GestorRutas.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public GestorRutas save(GestorRutas row) {
        return jdbc.queryForObject("INSERT INTO gestor_rutas (cedula, fecha_asignacion) VALUES (?, COALESCE(?, CURRENT_TIMESTAMP)) RETURNING cedula, fecha_asignacion", MAPPER, row.getCedula(), row.getFechaAsignacion());
    }

    @Override
    public java.util.Optional<GestorRutas> update(GestorRutas row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("fecha_asignacion")) { columns.add("fecha_asignacion = ?"); values.add(row.getFechaAsignacion()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE gestor_rutas SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING cedula, fecha_asignacion", MAPPER, values.toArray()).stream().findFirst();
    }
}
