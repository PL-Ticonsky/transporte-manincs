package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.Solicitud;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public class SolicitudRepository {

    private static final String COLUMNAS = "id_solicitud, id_bodega_origen, id_municipio_destino, "
            + "id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, "
            + "fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, "
            + "estado_solicitud, observaciones";

    private static final RowMapper<Solicitud> MAPPER = (rs, rowNum) -> {
        Solicitud s = new Solicitud();
        s.setIdSolicitud(rs.getInt("id_solicitud"));
        s.setIdBodegaOrigen(rs.getObject("id_bodega_origen", Integer.class));
        s.setIdMunicipioDestino(rs.getObject("id_municipio_destino", Integer.class));
        s.setIdTipoCarga(rs.getObject("id_tipo_carga", Integer.class));
        s.setDireccionDestino(rs.getString("direccion_destino"));
        s.setPesoCargaKg(rs.getBigDecimal("peso_carga_kg"));
        s.setDescripcionMercancia(rs.getString("descripcion_mercancia"));
        s.setFechaCreacion(rs.getObject("fecha_creacion", OffsetDateTime.class));
        s.setFechaRecoleccionSolicitada(rs.getObject("fecha_recoleccion_solicitada", OffsetDateTime.class));
        s.setFechaEntregaEstimada(rs.getObject("fecha_entrega_estimada", OffsetDateTime.class));
        s.setEstadoSolicitud(rs.getString("estado_solicitud"));
        s.setObservaciones(rs.getString("observaciones"));
        return s;
    };

    private final JdbcTemplate jdbc;
    private final NamedParameterJdbcTemplate namedJdbc;

    public SolicitudRepository(JdbcTemplate jdbc, NamedParameterJdbcTemplate namedJdbc) {
        this.jdbc = jdbc;
        this.namedJdbc = namedJdbc;
    }

    public List<Solicitud> findAll() {
        return jdbc.query("SELECT " + COLUMNAS + " FROM solicitud ORDER BY id_solicitud", MAPPER);
    }

    public Optional<Solicitud> findById(int id) {
        return jdbc.query("SELECT " + COLUMNAS + " FROM solicitud WHERE id_solicitud = ?",
                MAPPER, id).stream().findFirst();
    }

    public Solicitud save(Solicitud solicitud) {
        String sql = """
                INSERT INTO solicitud (
                    id_bodega_origen, id_municipio_destino, id_tipo_carga,
                    direccion_destino, peso_carga_kg, descripcion_mercancia,
                    fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada,
                    estado_solicitud, observaciones)
                VALUES (
                    :idBodegaOrigen, :idMunicipioDestino, :idTipoCarga,
                    :direccionDestino, :pesoCargaKg, :descripcionMercancia,
                    COALESCE(:fechaCreacion, CURRENT_TIMESTAMP),
                    :fechaRecoleccionSolicitada, :fechaEntregaEstimada,
                    COALESCE(:estadoSolicitud, 'PENDIENTE'), :observaciones)
                """;
        KeyHolder keys = new GeneratedKeyHolder();
        namedJdbc.update(sql, parameters(solicitud), keys, new String[]{"id_solicitud"});
        return findById(keys.getKey().intValue()).orElseThrow();
    }

    public boolean update(int id, Solicitud solicitud) {
        String sql = """
                UPDATE solicitud SET
                    id_bodega_origen = :idBodegaOrigen,
                    id_municipio_destino = :idMunicipioDestino,
                    id_tipo_carga = :idTipoCarga,
                    direccion_destino = :direccionDestino,
                    peso_carga_kg = :pesoCargaKg,
                    descripcion_mercancia = :descripcionMercancia,
                    fecha_recoleccion_solicitada = :fechaRecoleccionSolicitada,
                    fecha_entrega_estimada = :fechaEntregaEstimada,
                    estado_solicitud = :estadoSolicitud,
                    observaciones = :observaciones
                WHERE id_solicitud = :id
                """;
        return namedJdbc.update(sql, parameters(solicitud).addValue("id", id)) > 0;
    }

    public boolean delete(int id) {
        return jdbc.update("DELETE FROM solicitud WHERE id_solicitud = ?", id) > 0;
    }

    private static MapSqlParameterSource parameters(Solicitud s) {
        return new MapSqlParameterSource()
                .addValue("idBodegaOrigen", s.getIdBodegaOrigen())
                .addValue("idMunicipioDestino", s.getIdMunicipioDestino())
                .addValue("idTipoCarga", s.getIdTipoCarga())
                .addValue("direccionDestino", s.getDireccionDestino())
                .addValue("pesoCargaKg", s.getPesoCargaKg())
                .addValue("descripcionMercancia", s.getDescripcionMercancia())
                .addValue("fechaCreacion", s.getFechaCreacion())
                .addValue("fechaRecoleccionSolicitada", s.getFechaRecoleccionSolicitada())
                .addValue("fechaEntregaEstimada", s.getFechaEntregaEstimada())
                .addValue("estadoSolicitud", s.getEstadoSolicitud())
                .addValue("observaciones", s.getObservaciones());
    }
}
