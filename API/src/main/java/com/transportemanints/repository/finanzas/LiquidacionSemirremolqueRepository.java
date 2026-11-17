package com.transportemanints.repository.finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para LiquidacionSemirremolque; consultas pendientes. */
@Repository
public class LiquidacionSemirremolqueRepository {

    protected final JdbcTemplate jdbc;

    public LiquidacionSemirremolqueRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
