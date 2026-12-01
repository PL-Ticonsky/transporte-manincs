package com.transportemanints.repository.finanzas;

import com.transportemanints.model.finanzas.SalarioBase;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class SalarioBaseRepository extends JdbcEntityRepository<SalarioBase> {
    private static final String SELECT = "SELECT id_salario, cedula_conductor, valor_salario, fecha_inicio_vigencia, fecha_fin_vigencia, fecha_registro FROM salario_base";
    private static final String WHERE = "id_salario = ?";
    private static final String ORDER = "id_salario";
    private static final RowMapper<SalarioBase> MAPPER = (rs, n) -> {
        SalarioBase row = new SalarioBase();
        row.setIdSalario(rs.getObject("id_salario", Integer.class));
        row.setCedulaConductor(rs.getString("cedula_conductor"));
        row.setValorSalario(rs.getBigDecimal("valor_salario"));
        row.setFechaInicioVigencia(rs.getObject("fecha_inicio_vigencia", LocalDate.class));
        row.setFechaFinVigencia(rs.getObject("fecha_fin_vigencia", LocalDate.class));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        return row;
    };

    public SalarioBaseRepository(JdbcTemplate jdbc) {
        super(jdbc, "salario_base", "/salarios-base", SalarioBase.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public SalarioBase save(SalarioBase row) {
        return jdbc.queryForObject("INSERT INTO salario_base (cedula_conductor, valor_salario, fecha_inicio_vigencia, fecha_fin_vigencia, fecha_registro) VALUES (?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP)) RETURNING id_salario, cedula_conductor, valor_salario, fecha_inicio_vigencia, fecha_fin_vigencia, fecha_registro", MAPPER, row.getCedulaConductor(), row.getValorSalario(), row.getFechaInicioVigencia(), row.getFechaFinVigencia(), row.getFechaRegistro());
    }

    @Override
    public java.util.Optional<SalarioBase> update(SalarioBase row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("cedula_conductor")) { columns.add("cedula_conductor = ?"); values.add(row.getCedulaConductor()); }
        if (allowed.contains("valor_salario")) { columns.add("valor_salario = ?"); values.add(row.getValorSalario()); }
        if (allowed.contains("fecha_inicio_vigencia")) { columns.add("fecha_inicio_vigencia = ?"); values.add(row.getFechaInicioVigencia()); }
        if (allowed.contains("fecha_fin_vigencia")) { columns.add("fecha_fin_vigencia = ?"); values.add(row.getFechaFinVigencia()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE salario_base SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_salario, cedula_conductor, valor_salario, fecha_inicio_vigencia, fecha_fin_vigencia, fecha_registro", MAPPER, values.toArray()).stream().findFirst();
    }
}
