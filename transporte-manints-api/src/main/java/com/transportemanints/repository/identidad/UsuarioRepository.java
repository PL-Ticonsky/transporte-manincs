package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Usuario; consultas pendientes. */
@Repository
public class UsuarioRepository {

    protected final JdbcTemplate jdbc;

    public UsuarioRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
