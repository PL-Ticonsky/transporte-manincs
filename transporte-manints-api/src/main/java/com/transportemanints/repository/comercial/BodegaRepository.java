package com.transportemanints.repository.comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Bodega; consultas pendientes. */
@Repository
public class BodegaRepository {

    protected final JdbcTemplate jdbc;

    public BodegaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
