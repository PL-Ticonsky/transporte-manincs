package com.transportemanints.repository.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditGerente;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class AuditGerenteRepository extends JdbcEntityRepository<AuditGerente> {
    private static final String SELECT = "SELECT id_auditoria, id_registro, operacion, fecha_operacion, cedula_responsable, datos_anteriores, datos_nuevos FROM audit_gerente";
    private static final String WHERE = "id_auditoria = ?";
    private static final String ORDER = "id_auditoria";
    private static final RowMapper<AuditGerente> MAPPER = (rs, n) -> {
        AuditGerente row = new AuditGerente();
        row.setIdAuditoria(rs.getObject("id_auditoria", Integer.class));
        row.setIdRegistro(rs.getString("id_registro"));
        row.setOperacion(rs.getString("operacion"));
        row.setFechaOperacion(rs.getObject("fecha_operacion", OffsetDateTime.class));
        row.setCedulaResponsable(rs.getString("cedula_responsable"));
        row.setDatosAnteriores(rs.getString("datos_anteriores"));
        row.setDatosNuevos(rs.getString("datos_nuevos"));
        return row;
    };

    public AuditGerenteRepository(JdbcTemplate jdbc) {
        super(jdbc, "audit_gerente", "/auditorias/gerente", AuditGerente.class, SELECT, WHERE, ORDER, MAPPER, true);
    }
}
