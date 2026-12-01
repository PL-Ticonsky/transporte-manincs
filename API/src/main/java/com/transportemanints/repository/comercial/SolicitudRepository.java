package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.Solicitud;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class SolicitudRepository extends JdbcEntityRepository<Solicitud> {
    private static final String SELECT = "SELECT id_solicitud, id_bodega_origen, id_municipio_destino, id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, estado_solicitud, observaciones FROM solicitud";
    private static final String WHERE = "id_solicitud = ?";
    private static final String ORDER = "id_solicitud";
    private static final RowMapper<Solicitud> MAPPER = (rs, n) -> {
        Solicitud row = new Solicitud();
        row.setIdSolicitud(rs.getObject("id_solicitud", Integer.class));
        row.setIdBodegaOrigen(rs.getObject("id_bodega_origen", Integer.class));
        row.setIdMunicipioDestino(rs.getObject("id_municipio_destino", Integer.class));
        row.setIdTipoCarga(rs.getObject("id_tipo_carga", Integer.class));
        row.setDireccionDestino(rs.getString("direccion_destino"));
        row.setPesoCargaKg(rs.getBigDecimal("peso_carga_kg"));
        row.setDescripcionMercancia(rs.getString("descripcion_mercancia"));
        row.setFechaCreacion(rs.getObject("fecha_creacion", OffsetDateTime.class));
        row.setFechaRecoleccionSolicitada(rs.getObject("fecha_recoleccion_solicitada", OffsetDateTime.class));
        row.setFechaEntregaEstimada(rs.getObject("fecha_entrega_estimada", OffsetDateTime.class));
        row.setEstadoSolicitud(rs.getString("estado_solicitud"));
        row.setObservaciones(rs.getString("observaciones"));
        return row;
    };

    public SolicitudRepository(JdbcTemplate jdbc) {
        super(jdbc, "solicitud", "/solicitudes", Solicitud.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Solicitud save(Solicitud row) {
        return jdbc.queryForObject("INSERT INTO solicitud (id_bodega_origen, id_municipio_destino, id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, estado_solicitud, observaciones) VALUES (?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), ?, ?, COALESCE(?, 'pendiente'), ?) RETURNING id_solicitud, id_bodega_origen, id_municipio_destino, id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, estado_solicitud, observaciones", MAPPER, row.getIdBodegaOrigen(), row.getIdMunicipioDestino(), row.getIdTipoCarga(), row.getDireccionDestino(), row.getPesoCargaKg(), row.getDescripcionMercancia(), row.getFechaCreacion(), row.getFechaRecoleccionSolicitada(), row.getFechaEntregaEstimada(), row.getEstadoSolicitud(), row.getObservaciones());
    }

    @Override
    public java.util.Optional<Solicitud> update(Solicitud row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_bodega_origen")) { columns.add("id_bodega_origen = ?"); values.add(row.getIdBodegaOrigen()); }
        if (allowed.contains("id_municipio_destino")) { columns.add("id_municipio_destino = ?"); values.add(row.getIdMunicipioDestino()); }
        if (allowed.contains("id_tipo_carga")) { columns.add("id_tipo_carga = ?"); values.add(row.getIdTipoCarga()); }
        if (allowed.contains("direccion_destino")) { columns.add("direccion_destino = ?"); values.add(row.getDireccionDestino()); }
        if (allowed.contains("peso_carga_kg")) { columns.add("peso_carga_kg = ?"); values.add(row.getPesoCargaKg()); }
        if (allowed.contains("descripcion_mercancia")) { columns.add("descripcion_mercancia = ?"); values.add(row.getDescripcionMercancia()); }
        if (allowed.contains("fecha_recoleccion_solicitada")) { columns.add("fecha_recoleccion_solicitada = ?"); values.add(row.getFechaRecoleccionSolicitada()); }
        if (allowed.contains("fecha_entrega_estimada")) { columns.add("fecha_entrega_estimada = ?"); values.add(row.getFechaEntregaEstimada()); }
        if (allowed.contains("estado_solicitud")) { columns.add("estado_solicitud = ?"); values.add(row.getEstadoSolicitud()); }
        if (allowed.contains("observaciones")) { columns.add("observaciones = ?"); values.add(row.getObservaciones()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE solicitud SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_solicitud, id_bodega_origen, id_municipio_destino, id_tipo_carga, direccion_destino, peso_carga_kg, descripcion_mercancia, fecha_creacion, fecha_recoleccion_solicitada, fecha_entrega_estimada, estado_solicitud, observaciones", MAPPER, values.toArray()).stream().findFirst();
    }
}
