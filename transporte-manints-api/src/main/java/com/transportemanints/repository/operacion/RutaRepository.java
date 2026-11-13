package com.transportemanints.repository.operacion;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Ruta; consultas pendientes. */
@Repository
public class RutaRepository {

    protected final JdbcTemplate jdbc;

    public RutaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
