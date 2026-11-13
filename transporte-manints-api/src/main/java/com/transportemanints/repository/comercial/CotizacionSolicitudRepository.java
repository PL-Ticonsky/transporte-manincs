package com.transportemanints.repository.comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para CotizacionSolicitud; consultas pendientes. */
@Repository
public class CotizacionSolicitudRepository {

    protected final JdbcTemplate jdbc;

    public CotizacionSolicitudRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
