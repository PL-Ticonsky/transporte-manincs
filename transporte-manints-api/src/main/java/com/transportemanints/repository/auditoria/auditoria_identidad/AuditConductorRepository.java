package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditConductor; consultas pendientes. */
@Repository
public class AuditConductorRepository {

    protected final JdbcTemplate jdbc;

    public AuditConductorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
