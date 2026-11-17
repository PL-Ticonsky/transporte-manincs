package com.transportemanints.repository.auditoria.auditoria_flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditTractocamion; consultas pendientes. */
@Repository
public class AuditTractocamionRepository {

    protected final JdbcTemplate jdbc;

    public AuditTractocamionRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
