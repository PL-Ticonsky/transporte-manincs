package com.transportemanints.repository.auditoria.auditoria_comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditBodega; consultas pendientes. */
@Repository
public class AuditBodegaRepository {

    protected final JdbcTemplate jdbc;

    public AuditBodegaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
