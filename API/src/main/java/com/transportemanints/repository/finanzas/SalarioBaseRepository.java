package com.transportemanints.repository.finanzas;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para SalarioBase; consultas pendientes. */
@Repository
public class SalarioBaseRepository {

    protected final JdbcTemplate jdbc;

    public SalarioBaseRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
