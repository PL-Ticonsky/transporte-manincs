package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Conductor; consultas pendientes. */
@Repository
public class ConductorRepository {

    protected final JdbcTemplate jdbc;

    public ConductorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
