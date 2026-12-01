package com.transportemanints.repository.identidad;

import com.transportemanints.model.identidad.Usuario;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class UsuarioRepository extends JdbcEntityRepository<Usuario> {
    private static final String SELECT = "SELECT cedula, nombres, apellidos, direccion, id_municipio, correo, fecha_nacimiento, fecha_creacion, activo FROM usuario";
    private static final String WHERE = "cedula = ?";
    private static final String ORDER = "cedula";
    private static final RowMapper<Usuario> MAPPER = (rs, n) -> {
        Usuario row = new Usuario();
        row.setCedula(rs.getString("cedula"));
        row.setNombres(rs.getString("nombres"));
        row.setApellidos(rs.getString("apellidos"));
        row.setDireccion(rs.getString("direccion"));
        row.setIdMunicipio(rs.getObject("id_municipio", Integer.class));
        row.setCorreo(rs.getString("correo"));
        row.setFechaNacimiento(rs.getObject("fecha_nacimiento", LocalDate.class));
        row.setFechaCreacion(rs.getObject("fecha_creacion", OffsetDateTime.class));
        row.setActivo(rs.getObject("activo", Boolean.class));
        return row;
    };

    public UsuarioRepository(JdbcTemplate jdbc) {
        super(jdbc, "usuario", "/usuarios", Usuario.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Usuario save(Usuario row) {
        return jdbc.queryForObject("INSERT INTO usuario (cedula, nombres, apellidos, direccion, id_municipio, correo, fecha_nacimiento, fecha_creacion, activo) VALUES (?, ?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), COALESCE(?, true)) RETURNING cedula, nombres, apellidos, direccion, id_municipio, correo, fecha_nacimiento, fecha_creacion, activo", MAPPER, row.getCedula(), row.getNombres(), row.getApellidos(), row.getDireccion(), row.getIdMunicipio(), row.getCorreo(), row.getFechaNacimiento(), row.getFechaCreacion(), row.getActivo());
    }

    @Override
    public java.util.Optional<Usuario> update(Usuario row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("nombres")) { columns.add("nombres = ?"); values.add(row.getNombres()); }
        if (allowed.contains("apellidos")) { columns.add("apellidos = ?"); values.add(row.getApellidos()); }
        if (allowed.contains("direccion")) { columns.add("direccion = ?"); values.add(row.getDireccion()); }
        if (allowed.contains("id_municipio")) { columns.add("id_municipio = ?"); values.add(row.getIdMunicipio()); }
        if (allowed.contains("correo")) { columns.add("correo = ?"); values.add(row.getCorreo()); }
        if (allowed.contains("fecha_nacimiento")) { columns.add("fecha_nacimiento = ?"); values.add(row.getFechaNacimiento()); }
        if (allowed.contains("activo")) { columns.add("activo = ?"); values.add(row.getActivo()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE usuario SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING cedula, nombres, apellidos, direccion, id_municipio, correo, fecha_nacimiento, fecha_creacion, activo", MAPPER, values.toArray()).stream().findFirst();
    }
}
