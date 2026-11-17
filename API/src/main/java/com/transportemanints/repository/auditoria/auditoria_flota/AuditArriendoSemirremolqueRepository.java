package com.transportemanints.repository.auditoria.auditoria_flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditArriendoSemirremolque; consultas pendientes. */
@Repository
public class AuditArriendoSemirremolqueRepository {

    protected final JdbcTemplate jdbc;

    public AuditArriendoSemirremolqueRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
