package com.transportemanints.repository.auditoria.auditoria_finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditLiquidacionTractocamion; consultas pendientes. */
@Repository
public class AuditLiquidacionTractocamionRepository {

    protected final JdbcTemplate jdbc;

    public AuditLiquidacionTractocamionRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
