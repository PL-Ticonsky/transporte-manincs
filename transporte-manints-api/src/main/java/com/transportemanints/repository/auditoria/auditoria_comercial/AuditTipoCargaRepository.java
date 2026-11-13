package com.transportemanints.repository.auditoria.auditoria_comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditTipoCarga; consultas pendientes. */
@Repository
public class AuditTipoCargaRepository {

    protected final JdbcTemplate jdbc;

    public AuditTipoCargaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
