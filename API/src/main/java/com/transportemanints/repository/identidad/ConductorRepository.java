package com.transportemanints.repository.identidad;

import com.transportemanints.model.identidad.Conductor;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class ConductorRepository extends JdbcEntityRepository<Conductor> {
    private static final String SELECT = "SELECT cedula, numero_licencia, categoria_licencia, fecha_vencimiento_licencia, estado_habilitacion FROM conductor";
    private static final String WHERE = "cedula = ?";
    private static final String ORDER = "cedula";
    private static final RowMapper<Conductor> MAPPER = (rs, n) -> {
        Conductor row = new Conductor();
        row.setCedula(rs.getString("cedula"));
        row.setNumeroLicencia(rs.getString("numero_licencia"));
        row.setCategoriaLicencia(rs.getString("categoria_licencia"));
        row.setFechaVencimientoLicencia(rs.getObject("fecha_vencimiento_licencia", LocalDate.class));
        row.setEstadoHabilitacion(rs.getString("estado_habilitacion"));
        return row;
    };

    public ConductorRepository(JdbcTemplate jdbc) {
        super(jdbc, "conductor", "/conductores", Conductor.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Conductor save(Conductor row) {
        return jdbc.queryForObject("INSERT INTO conductor (cedula, numero_licencia, categoria_licencia, fecha_vencimiento_licencia, estado_habilitacion) VALUES (?, ?, ?, ?, ?) RETURNING cedula, numero_licencia, categoria_licencia, fecha_vencimiento_licencia, estado_habilitacion", MAPPER, row.getCedula(), row.getNumeroLicencia(), row.getCategoriaLicencia(), row.getFechaVencimientoLicencia(), row.getEstadoHabilitacion());
    }

    @Override
    public java.util.Optional<Conductor> update(Conductor row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("numero_licencia")) { columns.add("numero_licencia = ?"); values.add(row.getNumeroLicencia()); }
        if (allowed.contains("categoria_licencia")) { columns.add("categoria_licencia = ?"); values.add(row.getCategoriaLicencia()); }
        if (allowed.contains("fecha_vencimiento_licencia")) { columns.add("fecha_vencimiento_licencia = ?"); values.add(row.getFechaVencimientoLicencia()); }
        if (allowed.contains("estado_habilitacion")) { columns.add("estado_habilitacion = ?"); values.add(row.getEstadoHabilitacion()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE conductor SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING cedula, numero_licencia, categoria_licencia, fecha_vencimiento_licencia, estado_habilitacion", MAPPER, values.toArray()).stream().findFirst();
    }
}
