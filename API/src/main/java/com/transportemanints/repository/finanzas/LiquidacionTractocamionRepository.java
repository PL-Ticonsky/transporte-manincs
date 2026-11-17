package com.transportemanints.repository.finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para LiquidacionTractocamion; consultas pendientes. */
@Repository
public class LiquidacionTractocamionRepository {

    protected final JdbcTemplate jdbc;

    public LiquidacionTractocamionRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
