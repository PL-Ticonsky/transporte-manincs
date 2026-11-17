package com.transportemanints.repository.comercial;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para PagoProveedor; consultas pendientes. */
@Repository
public class PagoProveedorRepository {

    protected final JdbcTemplate jdbc;

    public PagoProveedorRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
