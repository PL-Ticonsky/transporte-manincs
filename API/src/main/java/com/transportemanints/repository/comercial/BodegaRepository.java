package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.Bodega;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class BodegaRepository extends JdbcEntityRepository<Bodega> {
    private static final String SELECT = "SELECT id_bodega, nit_proveedor, cedula_gerente, direccion, id_municipio, nombre_bodega, fecha_registro, activa FROM bodega";
    private static final String WHERE = "id_bodega = ?";
    private static final String ORDER = "id_bodega";
    private static final RowMapper<Bodega> MAPPER = (rs, n) -> {
        Bodega row = new Bodega();
        row.setIdBodega(rs.getObject("id_bodega", Integer.class));
        row.setNitProveedor(rs.getString("nit_proveedor"));
        row.setCedulaGerente(rs.getString("cedula_gerente"));
        row.setDireccion(rs.getString("direccion"));
        row.setIdMunicipio(rs.getObject("id_municipio", Integer.class));
        row.setNombreBodega(rs.getString("nombre_bodega"));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        row.setActiva(rs.getObject("activa", Boolean.class));
        return row;
    };

    public BodegaRepository(JdbcTemplate jdbc) {
        super(jdbc, "bodega", "/bodegas", Bodega.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Bodega save(Bodega row) {
        return jdbc.queryForObject("INSERT INTO bodega (nit_proveedor, cedula_gerente, direccion, id_municipio, nombre_bodega, fecha_registro, activa) VALUES (?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), COALESCE(?, true)) RETURNING id_bodega, nit_proveedor, cedula_gerente, direccion, id_municipio, nombre_bodega, fecha_registro, activa", MAPPER, row.getNitProveedor(), row.getCedulaGerente(), row.getDireccion(), row.getIdMunicipio(), row.getNombreBodega(), row.getFechaRegistro(), row.getActiva());
    }

    @Override
    public java.util.Optional<Bodega> update(Bodega row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("nit_proveedor")) { columns.add("nit_proveedor = ?"); values.add(row.getNitProveedor()); }
        if (allowed.contains("cedula_gerente")) { columns.add("cedula_gerente = ?"); values.add(row.getCedulaGerente()); }
        if (allowed.contains("direccion")) { columns.add("direccion = ?"); values.add(row.getDireccion()); }
        if (allowed.contains("id_municipio")) { columns.add("id_municipio = ?"); values.add(row.getIdMunicipio()); }
        if (allowed.contains("nombre_bodega")) { columns.add("nombre_bodega = ?"); values.add(row.getNombreBodega()); }
        if (allowed.contains("activa")) { columns.add("activa = ?"); values.add(row.getActiva()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE bodega SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_bodega, nit_proveedor, cedula_gerente, direccion, id_municipio, nombre_bodega, fecha_registro, activa", MAPPER, values.toArray()).stream().findFirst();
    }
}
