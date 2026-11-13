package com.transportemanints.repository.finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Multa; consultas pendientes. */
@Repository
public class MultaRepository {

    protected final JdbcTemplate jdbc;

    public MultaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
