package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Analista; consultas pendientes. */
@Repository
public class AnalistaRepository {

    protected final JdbcTemplate jdbc;

    public AnalistaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
