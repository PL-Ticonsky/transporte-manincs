package com.transportemanints.repository.auditoria.auditoria_finanzas;

import com.transportemanints.model.auditoria.auditoria_finanzas.AuditMulta;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class AuditMultaRepository extends JdbcEntityRepository<AuditMulta> {
    private static final String SELECT = "SELECT id_auditoria, id_multa, operacion, fecha_operacion, cedula_responsable, datos_anteriores, datos_nuevos FROM audit_multa";
    private static final String WHERE = "id_auditoria = ?";
    private static final String ORDER = "id_auditoria";
    private static final RowMapper<AuditMulta> MAPPER = (rs, n) -> {
        AuditMulta row = new AuditMulta();
        row.setIdAuditoria(rs.getObject("id_auditoria", Integer.class));
        row.setIdMulta(rs.getObject("id_multa", Integer.class));
        row.setOperacion(rs.getString("operacion"));
        row.setFechaOperacion(rs.getObject("fecha_operacion", OffsetDateTime.class));
        row.setCedulaResponsable(rs.getString("cedula_responsable"));
        row.setDatosAnteriores(rs.getString("datos_anteriores"));
        row.setDatosNuevos(rs.getString("datos_nuevos"));
        return row;
    };

    public AuditMultaRepository(JdbcTemplate jdbc) {
        super(jdbc, "audit_multa", "/auditorias/multa", AuditMulta.class, SELECT, WHERE, ORDER, MAPPER, true);
    }
}
