package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Propietario; consultas pendientes. */
@Repository
public class PropietarioRepository {

    protected final JdbcTemplate jdbc;

    public PropietarioRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
