package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditTelefono; consultas pendientes. */
@Repository
public class AuditTelefonoRepository {

    protected final JdbcTemplate jdbc;

    public AuditTelefonoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
