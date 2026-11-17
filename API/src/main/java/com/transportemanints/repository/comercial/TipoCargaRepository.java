package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.TipoCarga;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class TipoCargaRepository {

    private static final RowMapper<TipoCarga> MAPPER = (rs, rowNum) -> {
        TipoCarga tipo = new TipoCarga();
        tipo.setIdTipoCarga(rs.getInt("id_tipo_carga"));
        tipo.setCodigoCarga(rs.getString("codigo_carga"));
        tipo.setDescripcion(rs.getString("descripcion"));
        tipo.setRequiereRefrigeracion(rs.getBoolean("requiere_refrigeracion"));
        tipo.setPrecioKgKm(rs.getBigDecimal("precio_kg_km"));
        tipo.setActivo(rs.getBoolean("activo"));
        return tipo;
    };

    private final JdbcTemplate jdbc;
    private final NamedParameterJdbcTemplate namedJdbc;

    public TipoCargaRepository(JdbcTemplate jdbc, NamedParameterJdbcTemplate namedJdbc) {
        this.jdbc = jdbc;
        this.namedJdbc = namedJdbc;
    }

    public List<TipoCarga> findAll() {
        return jdbc.query("""
                SELECT id_tipo_carga, codigo_carga, descripcion,
                       requiere_refrigeracion, precio_kg_km, activo
                  FROM tipo_carga ORDER BY id_tipo_carga
                """, MAPPER);
    }

    public TipoCarga save(TipoCarga tipo) {
        String sql = """
                INSERT INTO tipo_carga (codigo_carga, descripcion,
                                        requiere_refrigeracion, precio_kg_km, activo)
                VALUES (:codigoCarga, :descripcion, :requiereRefrigeracion,
                        :precioKgKm, :activo)
                """;
        MapSqlParameterSource params = new MapSqlParameterSource()
                .addValue("codigoCarga", tipo.getCodigoCarga())
                .addValue("descripcion", tipo.getDescripcion())
                .addValue("requiereRefrigeracion", Boolean.TRUE.equals(tipo.getRequiereRefrigeracion()))
                .addValue("precioKgKm", tipo.getPrecioKgKm())
                .addValue("activo", tipo.getActivo() == null || tipo.getActivo());
        KeyHolder keys = new GeneratedKeyHolder();
        namedJdbc.update(sql, params, keys, new String[]{"id_tipo_carga"});
        int id = keys.getKey().intValue();
        return jdbc.queryForObject("""
                SELECT id_tipo_carga, codigo_carga, descripcion,
                       requiere_refrigeracion, precio_kg_km, activo
                  FROM tipo_carga WHERE id_tipo_carga = ?
                """, MAPPER, id);
    }
}
