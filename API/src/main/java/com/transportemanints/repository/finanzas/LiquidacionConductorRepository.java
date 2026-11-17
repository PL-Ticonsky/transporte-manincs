package com.transportemanints.repository.finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para LiquidacionConductor; consultas pendientes. */
@Repository
public class LiquidacionConductorRepository {

    protected final JdbcTemplate jdbc;

    public LiquidacionConductorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
