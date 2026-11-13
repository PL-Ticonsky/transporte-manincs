package com.transportemanints.repository.auditoria.auditoria_identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditGerente; consultas pendientes. */
@Repository
public class AuditGerenteRepository {

    protected final JdbcTemplate jdbc;

    public AuditGerenteRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
