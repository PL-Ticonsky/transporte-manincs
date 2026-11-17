package com.transportemanints.repository.comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para Proveedor; consultas pendientes. */
@Repository
public class ProveedorRepository {

    protected final JdbcTemplate jdbc;

    public ProveedorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
