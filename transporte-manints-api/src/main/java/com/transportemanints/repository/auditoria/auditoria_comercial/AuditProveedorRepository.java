package com.transportemanints.repository.auditoria.auditoria_comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditProveedor; consultas pendientes. */
@Repository
public class AuditProveedorRepository {

    protected final JdbcTemplate jdbc;

    public AuditProveedorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
