package com.transportemanints.repository.identidad;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Gerente; consultas pendientes. */
@Repository
public class GerenteRepository {

    protected final JdbcTemplate jdbc;

    public GerenteRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
