package com.transportemanints.repository.flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Tractocamion; consultas pendientes. */
@Repository
public class TractocamionRepository {

    protected final JdbcTemplate jdbc;

    public TractocamionRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
