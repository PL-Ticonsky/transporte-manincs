package com.transportemanints.repository.flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Semirremolque; consultas pendientes. */
@Repository
public class SemirremolqueRepository {

    protected final JdbcTemplate jdbc;

    public SemirremolqueRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
