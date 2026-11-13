package com.transportemanints.repository.comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Solicitud; consultas pendientes. */
@Repository
public class SolicitudRepository {

    protected final JdbcTemplate jdbc;

    public SolicitudRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
