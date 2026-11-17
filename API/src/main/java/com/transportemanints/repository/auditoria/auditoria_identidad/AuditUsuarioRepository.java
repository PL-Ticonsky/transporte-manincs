package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditUsuario; consultas pendientes. */
@Repository
public class AuditUsuarioRepository {

    protected final JdbcTemplate jdbc;

    public AuditUsuarioRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
