package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.TipoCarga;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class TipoCargaRepository extends JdbcEntityRepository<TipoCarga> {
    private static final String SELECT = "SELECT id_tipo_carga, codigo_carga, descripcion, requiere_refrigeracion, precio_kg_km, activo FROM tipo_carga";
    private static final String WHERE = "id_tipo_carga = ?";
    private static final String ORDER = "id_tipo_carga";
    private static final RowMapper<TipoCarga> MAPPER = (rs, n) -> {
        TipoCarga row = new TipoCarga();
        row.setIdTipoCarga(rs.getObject("id_tipo_carga", Integer.class));
        row.setCodigoCarga(rs.getString("codigo_carga"));
        row.setDescripcion(rs.getString("descripcion"));
        row.setRequiereRefrigeracion(rs.getObject("requiere_refrigeracion", Boolean.class));
        row.setPrecioKgKm(rs.getBigDecimal("precio_kg_km"));
        row.setActivo(rs.getObject("activo", Boolean.class));
        return row;
    };

    public TipoCargaRepository(JdbcTemplate jdbc) {
        super(jdbc, "tipo_carga", "/tipos-carga", TipoCarga.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public TipoCarga save(TipoCarga row) {
        return jdbc.queryForObject("INSERT INTO tipo_carga (codigo_carga, descripcion, requiere_refrigeracion, precio_kg_km, activo) VALUES (?, ?, COALESCE(?, false), ?, COALESCE(?, true)) RETURNING id_tipo_carga, codigo_carga, descripcion, requiere_refrigeracion, precio_kg_km, activo", MAPPER, row.getCodigoCarga(), row.getDescripcion(), row.getRequiereRefrigeracion(), row.getPrecioKgKm(), row.getActivo());
    }

    @Override
    public java.util.Optional<TipoCarga> update(TipoCarga row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("codigo_carga")) { columns.add("codigo_carga = ?"); values.add(row.getCodigoCarga()); }
        if (allowed.contains("descripcion")) { columns.add("descripcion = ?"); values.add(row.getDescripcion()); }
        if (allowed.contains("requiere_refrigeracion")) { columns.add("requiere_refrigeracion = ?"); values.add(row.getRequiereRefrigeracion()); }
        if (allowed.contains("precio_kg_km")) { columns.add("precio_kg_km = ?"); values.add(row.getPrecioKgKm()); }
        if (allowed.contains("activo")) { columns.add("activo = ?"); values.add(row.getActivo()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE tipo_carga SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_tipo_carga, codigo_carga, descripcion, requiere_refrigeracion, precio_kg_km, activo", MAPPER, values.toArray()).stream().findFirst();
    }
}
