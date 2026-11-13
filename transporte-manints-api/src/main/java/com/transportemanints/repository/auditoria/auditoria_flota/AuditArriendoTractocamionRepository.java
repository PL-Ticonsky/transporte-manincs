package com.transportemanints.repository.auditoria.auditoria_flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditArriendoTractocamion; consultas pendientes. */
@Repository
public class AuditArriendoTractocamionRepository {

    protected final JdbcTemplate jdbc;

    public AuditArriendoTractocamionRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
