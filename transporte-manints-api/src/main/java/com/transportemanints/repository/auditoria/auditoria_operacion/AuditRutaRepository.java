package com.transportemanints.repository.auditoria.auditoria_operacion;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditRuta; consultas pendientes. */
@Repository
public class AuditRutaRepository {

    protected final JdbcTemplate jdbc;

    public AuditRutaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
