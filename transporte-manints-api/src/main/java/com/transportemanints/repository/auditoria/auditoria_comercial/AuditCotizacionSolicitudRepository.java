package com.transportemanints.repository.auditoria.auditoria_comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para AuditCotizacionSolicitud; consultas pendientes. */
@Repository
public class AuditCotizacionSolicitudRepository {

    protected final JdbcTemplate jdbc;

    public AuditCotizacionSolicitudRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
