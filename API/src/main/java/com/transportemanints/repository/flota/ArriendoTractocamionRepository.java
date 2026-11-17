package com.transportemanints.repository.flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para ArriendoTractocamion; consultas pendientes. */
@Repository
public class ArriendoTractocamionRepository {

    protected final JdbcTemplate jdbc;

    public ArriendoTractocamionRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
