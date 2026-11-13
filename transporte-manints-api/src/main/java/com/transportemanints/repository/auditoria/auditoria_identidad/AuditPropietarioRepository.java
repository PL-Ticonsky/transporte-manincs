package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditPropietario; consultas pendientes. */
@Repository
public class AuditPropietarioRepository {

    protected final JdbcTemplate jdbc;

    public AuditPropietarioRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
