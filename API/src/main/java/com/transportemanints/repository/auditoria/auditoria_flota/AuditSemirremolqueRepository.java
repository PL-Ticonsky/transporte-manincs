package com.transportemanints.repository.auditoria.auditoria_flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditSemirremolque; consultas pendientes. */
@Repository
public class AuditSemirremolqueRepository {

    protected final JdbcTemplate jdbc;

    public AuditSemirremolqueRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
