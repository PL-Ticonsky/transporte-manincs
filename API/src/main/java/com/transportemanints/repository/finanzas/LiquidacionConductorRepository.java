package com.transportemanints.repository.finanzas;

import com.transportemanints.model.finanzas.LiquidacionConductor;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class LiquidacionConductorRepository extends JdbcEntityRepository<LiquidacionConductor> {
    private static final String SELECT = "SELECT id_liquidacion_conductor, id_manifiesto, valor_base_carga, porcentaje_conductor, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago FROM liquidacion_conductor";
    private static final String WHERE = "id_liquidacion_conductor = ?";
    private static final String ORDER = "id_liquidacion_conductor";
    private static final RowMapper<LiquidacionConductor> MAPPER = (rs, n) -> {
        LiquidacionConductor row = new LiquidacionConductor();
        row.setIdLiquidacionConductor(rs.getObject("id_liquidacion_conductor", Integer.class));
        row.setIdManifiesto(rs.getObject("id_manifiesto", Integer.class));
        row.setValorBaseCarga(rs.getBigDecimal("valor_base_carga"));
        row.setPorcentajeConductor(rs.getBigDecimal("porcentaje_conductor"));
        row.setValorComision(rs.getBigDecimal("valor_comision"));
        row.setDescuentos(rs.getBigDecimal("descuentos"));
        row.setValorFinal(rs.getBigDecimal("valor_final"));
        row.setFechaLiquidacion(rs.getObject("fecha_liquidacion", OffsetDateTime.class));
        row.setFechaPago(rs.getObject("fecha_pago", OffsetDateTime.class));
        row.setEstadoPago(rs.getString("estado_pago"));
        return row;
    };

    public LiquidacionConductorRepository(JdbcTemplate jdbc) {
        super(jdbc, "liquidacion_conductor", "/liquidaciones-conductor", LiquidacionConductor.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public LiquidacionConductor save(LiquidacionConductor row) {
        return jdbc.queryForObject("INSERT INTO liquidacion_conductor (id_manifiesto, valor_base_carga, porcentaje_conductor, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago) VALUES (?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), ?, ?) RETURNING id_liquidacion_conductor, id_manifiesto, valor_base_carga, porcentaje_conductor, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago", MAPPER, row.getIdManifiesto(), row.getValorBaseCarga(), row.getPorcentajeConductor(), row.getValorComision(), row.getDescuentos(), row.getValorFinal(), row.getFechaLiquidacion(), row.getFechaPago(), row.getEstadoPago());
    }

    @Override
    public java.util.Optional<LiquidacionConductor> update(LiquidacionConductor row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_manifiesto")) { columns.add("id_manifiesto = ?"); values.add(row.getIdManifiesto()); }
        if (allowed.contains("valor_base_carga")) { columns.add("valor_base_carga = ?"); values.add(row.getValorBaseCarga()); }
        if (allowed.contains("porcentaje_conductor")) { columns.add("porcentaje_conductor = ?"); values.add(row.getPorcentajeConductor()); }
        if (allowed.contains("valor_comision")) { columns.add("valor_comision = ?"); values.add(row.getValorComision()); }
        if (allowed.contains("descuentos")) { columns.add("descuentos = ?"); values.add(row.getDescuentos()); }
        if (allowed.contains("valor_final")) { columns.add("valor_final = ?"); values.add(row.getValorFinal()); }
        if (allowed.contains("fecha_liquidacion")) { columns.add("fecha_liquidacion = ?"); values.add(row.getFechaLiquidacion()); }
        if (allowed.contains("fecha_pago")) { columns.add("fecha_pago = ?"); values.add(row.getFechaPago()); }
        if (allowed.contains("estado_pago")) { columns.add("estado_pago = ?"); values.add(row.getEstadoPago()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE liquidacion_conductor SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_liquidacion_conductor, id_manifiesto, valor_base_carga, porcentaje_conductor, valor_comision, descuentos, valor_final, fecha_liquidacion, fecha_pago, estado_pago", MAPPER, values.toArray()).stream().findFirst();
    }
}
