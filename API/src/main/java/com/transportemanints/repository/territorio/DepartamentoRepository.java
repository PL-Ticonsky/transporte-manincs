package com.transportemanints.repository.territorio;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Departamento; consultas pendientes. */
@Repository
public class DepartamentoRepository {

    protected final JdbcTemplate jdbc;

    public DepartamentoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
