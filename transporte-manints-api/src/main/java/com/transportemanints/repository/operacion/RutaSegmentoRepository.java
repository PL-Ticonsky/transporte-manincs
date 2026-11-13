package com.transportemanints.repository.operacion;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

/** Acceso JDBC para RutaSegmento; consultas pendientes. */
@Repository
public class RutaSegmentoRepository {

    protected final JdbcTemplate jdbc;

    public RutaSegmentoRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }
}
