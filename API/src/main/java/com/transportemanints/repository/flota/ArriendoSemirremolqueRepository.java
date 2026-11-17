package com.transportemanints.repository.flota;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para ArriendoSemirremolque; consultas pendientes. */
@Repository
public class ArriendoSemirremolqueRepository {

    protected final JdbcTemplate jdbc;

    public ArriendoSemirremolqueRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
