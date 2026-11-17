package com.transportemanints.repository.auditoria.auditoria_finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditSalarioBase; consultas pendientes. */
@Repository
public class AuditSalarioBaseRepository {

    protected final JdbcTemplate jdbc;

    public AuditSalarioBaseRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
