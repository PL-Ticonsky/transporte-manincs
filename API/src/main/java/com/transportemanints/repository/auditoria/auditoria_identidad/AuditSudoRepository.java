package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditSudo; consultas pendientes. */
@Repository
public class AuditSudoRepository {

    protected final JdbcTemplate jdbc;

    public AuditSudoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
