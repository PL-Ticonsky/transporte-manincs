package com.transportemanints.repository.territorio;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Municipio; consultas pendientes. */
@Repository
public class MunicipioRepository {

    protected final JdbcTemplate jdbc;

    public MunicipioRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
