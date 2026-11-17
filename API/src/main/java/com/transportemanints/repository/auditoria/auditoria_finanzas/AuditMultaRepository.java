package com.transportemanints.repository.auditoria.auditoria_finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditMulta; consultas pendientes. */
@Repository
public class AuditMultaRepository {

    protected final JdbcTemplate jdbc;

    public AuditMultaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
