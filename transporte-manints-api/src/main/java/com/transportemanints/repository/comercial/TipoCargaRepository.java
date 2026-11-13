package com.transportemanints.repository.comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para TipoCarga; consultas pendientes. */
@Repository
public class TipoCargaRepository {

    protected final JdbcTemplate jdbc;

    public TipoCargaRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
