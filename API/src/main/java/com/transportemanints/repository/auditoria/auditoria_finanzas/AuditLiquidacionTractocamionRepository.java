package com.transportemanints.repository.auditoria.auditoria_finanzas;

import com.transportemanints.model.auditoria.auditoria_finanzas.AuditLiquidacionTractocamion;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class AuditLiquidacionTractocamionRepository extends JdbcEntityRepository<AuditLiquidacionTractocamion> {
    private static final String SELECT = "SELECT id_auditoria, id_registro, operacion, fecha_operacion, cedula_responsable, datos_anteriores, datos_nuevos FROM audit_liquidacion_tractocamion";
    private static final String WHERE = "id_auditoria = ?";
    private static final String ORDER = "id_auditoria";
    private static final RowMapper<AuditLiquidacionTractocamion> MAPPER = (rs, n) -> {
        AuditLiquidacionTractocamion row = new AuditLiquidacionTractocamion();
        row.setIdAuditoria(rs.getObject("id_auditoria", Integer.class));
        row.setIdRegistro(rs.getString("id_registro"));
        row.setOperacion(rs.getString("operacion"));
        row.setFechaOperacion(rs.getObject("fecha_operacion", OffsetDateTime.class));
        row.setCedulaResponsable(rs.getString("cedula_responsable"));
        row.setDatosAnteriores(rs.getString("datos_anteriores"));
        row.setDatosNuevos(rs.getString("datos_nuevos"));
        return row;
    };

    public AuditLiquidacionTractocamionRepository(JdbcTemplate jdbc) {
        super(jdbc, "audit_liquidacion_tractocamion", "/auditorias/liquidacion-tractocamion", AuditLiquidacionTractocamion.class, SELECT, WHERE, ORDER, MAPPER, true);
    }
}
