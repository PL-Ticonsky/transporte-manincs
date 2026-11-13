package com.transportemanints.repository.auditoria.auditoria_finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditLiquidacionConductor; consultas pendientes. */
@Repository
public class AuditLiquidacionConductorRepository {

    protected final JdbcTemplate jdbc;

    public AuditLiquidacionConductorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
