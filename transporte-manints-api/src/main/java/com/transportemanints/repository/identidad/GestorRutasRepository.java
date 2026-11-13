package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para GestorRutas; consultas pendientes. */
@Repository
public class GestorRutasRepository {

    protected final JdbcTemplate jdbc;

    public GestorRutasRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
