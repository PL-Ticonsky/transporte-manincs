package com.transportemanints.repository.auditoria.auditoria_operacion;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditManifiesto; consultas pendientes. */
@Repository
public class AuditManifiestoRepository {

    protected final JdbcTemplate jdbc;

    public AuditManifiestoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
