package com.transportemanints.repository.operacion;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Manifiesto; consultas pendientes. */
@Repository
public class ManifiestoRepository {

    protected final JdbcTemplate jdbc;

    public ManifiestoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
