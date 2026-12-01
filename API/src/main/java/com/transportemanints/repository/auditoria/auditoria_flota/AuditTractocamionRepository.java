package com.transportemanints.repository.auditoria.auditoria_flota;

import com.transportemanints.model.auditoria.auditoria_flota.AuditTractocamion;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class AuditTractocamionRepository extends JdbcEntityRepository<AuditTractocamion> {
    private static final String SELECT = "SELECT id_auditoria, id_registro, operacion, fecha_operacion, cedula_responsable, datos_anteriores, datos_nuevos FROM audit_tractocamion";
    private static final String WHERE = "id_auditoria = ?";
    private static final String ORDER = "id_auditoria";
    private static final RowMapper<AuditTractocamion> MAPPER = (rs, n) -> {
        AuditTractocamion row = new AuditTractocamion();
        row.setIdAuditoria(rs.getObject("id_auditoria", Integer.class));
        row.setIdRegistro(rs.getString("id_registro"));
        row.setOperacion(rs.getString("operacion"));
        row.setFechaOperacion(rs.getObject("fecha_operacion", OffsetDateTime.class));
        row.setCedulaResponsable(rs.getString("cedula_responsable"));
        row.setDatosAnteriores(rs.getString("datos_anteriores"));
        row.setDatosNuevos(rs.getString("datos_nuevos"));
        return row;
    };

    public AuditTractocamionRepository(JdbcTemplate jdbc) {
        super(jdbc, "audit_tractocamion", "/auditorias/tractocamion", AuditTractocamion.class, SELECT, WHERE, ORDER, MAPPER, true);
    }
}
