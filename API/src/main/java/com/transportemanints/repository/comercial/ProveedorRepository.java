package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.Proveedor;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class ProveedorRepository extends JdbcEntityRepository<Proveedor> {
    private static final String SELECT = "SELECT nit, nombre_empresa, direccion_sede_principal, id_municipio, telefono, correo_contacto, fecha_registro, activo FROM proveedor";
    private static final String WHERE = "nit = ?";
    private static final String ORDER = "nit";
    private static final RowMapper<Proveedor> MAPPER = (rs, n) -> {
        Proveedor row = new Proveedor();
        row.setNit(rs.getString("nit"));
        row.setNombreEmpresa(rs.getString("nombre_empresa"));
        row.setDireccionSedePrincipal(rs.getString("direccion_sede_principal"));
        row.setIdMunicipio(rs.getObject("id_municipio", Integer.class));
        row.setTelefono(rs.getString("telefono"));
        row.setCorreoContacto(rs.getString("correo_contacto"));
        row.setFechaRegistro(rs.getObject("fecha_registro", OffsetDateTime.class));
        row.setActivo(rs.getObject("activo", Boolean.class));
        return row;
    };

    public ProveedorRepository(JdbcTemplate jdbc) {
        super(jdbc, "proveedor", "/proveedores", Proveedor.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Proveedor save(Proveedor row) {
        return jdbc.queryForObject("INSERT INTO proveedor (nit, nombre_empresa, direccion_sede_principal, id_municipio, telefono, correo_contacto, fecha_registro, activo) VALUES (?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), COALESCE(?, true)) RETURNING nit, nombre_empresa, direccion_sede_principal, id_municipio, telefono, correo_contacto, fecha_registro, activo", MAPPER, row.getNit(), row.getNombreEmpresa(), row.getDireccionSedePrincipal(), row.getIdMunicipio(), row.getTelefono(), row.getCorreoContacto(), row.getFechaRegistro(), row.getActivo());
    }

    @Override
    public java.util.Optional<Proveedor> update(Proveedor row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("nombre_empresa")) { columns.add("nombre_empresa = ?"); values.add(row.getNombreEmpresa()); }
        if (allowed.contains("direccion_sede_principal")) { columns.add("direccion_sede_principal = ?"); values.add(row.getDireccionSedePrincipal()); }
        if (allowed.contains("id_municipio")) { columns.add("id_municipio = ?"); values.add(row.getIdMunicipio()); }
        if (allowed.contains("telefono")) { columns.add("telefono = ?"); values.add(row.getTelefono()); }
        if (allowed.contains("correo_contacto")) { columns.add("correo_contacto = ?"); values.add(row.getCorreoContacto()); }
        if (allowed.contains("activo")) { columns.add("activo = ?"); values.add(row.getActivo()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE proveedor SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING nit, nombre_empresa, direccion_sede_principal, id_municipio, telefono, correo_contacto, fecha_registro, activo", MAPPER, values.toArray()).stream().findFirst();
    }
}
