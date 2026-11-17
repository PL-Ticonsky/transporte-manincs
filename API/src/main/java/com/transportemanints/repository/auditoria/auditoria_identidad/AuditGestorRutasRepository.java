package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditGestorRutas; consultas pendientes. */
@Repository
public class AuditGestorRutasRepository {

    protected final JdbcTemplate jdbc;

    public AuditGestorRutasRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
