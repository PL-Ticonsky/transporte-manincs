package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditAdmin; consultas pendientes. */
@Repository
public class AuditAdminRepository {

    protected final JdbcTemplate jdbc;

    public AuditAdminRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
