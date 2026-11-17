package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditAnalista; consultas pendientes. */
@Repository
public class AuditAnalistaRepository {

    protected final JdbcTemplate jdbc;

    public AuditAnalistaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
