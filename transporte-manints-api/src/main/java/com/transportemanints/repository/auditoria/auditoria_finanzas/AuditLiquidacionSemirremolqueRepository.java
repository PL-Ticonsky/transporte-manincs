package com.transportemanints.repository.auditoria.auditoria_finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditLiquidacionSemirremolque; consultas pendientes. */
@Repository
public class AuditLiquidacionSemirremolqueRepository {

    protected final JdbcTemplate jdbc;

    public AuditLiquidacionSemirremolqueRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
