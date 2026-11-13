package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Telefono; consultas pendientes. */
@Repository
public class TelefonoRepository {

    protected final JdbcTemplate jdbc;

    public TelefonoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
