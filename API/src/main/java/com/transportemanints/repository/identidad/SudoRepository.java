package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Sudo; consultas pendientes. */
@Repository
public class SudoRepository {

    protected final JdbcTemplate jdbc;

    public SudoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
