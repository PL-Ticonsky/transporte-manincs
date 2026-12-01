package com.transportemanints.repository.operacion;

import com.transportemanints.model.operacion.Manifiesto;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class ManifiestoRepository extends JdbcEntityRepository<Manifiesto> {
    private static final String SELECT = "SELECT id_manifiesto, id_pago_proveedor, cedula_admin, id_ruta, placa_tractocamion, placa_semirremolque, cedula_conductor, numero_manifiesto_rndc, fecha_creacion, fecha_inicio, fecha_finalizacion, estado_manifiesto FROM manifiesto";
    private static final String WHERE = "id_manifiesto = ?";
    private static final String ORDER = "id_manifiesto";
    private static final RowMapper<Manifiesto> MAPPER = (rs, n) -> {
        Manifiesto row = new Manifiesto();
        row.setIdManifiesto(rs.getObject("id_manifiesto", Integer.class));
        row.setIdPagoProveedor(rs.getObject("id_pago_proveedor", Integer.class));
        row.setCedulaAdmin(rs.getString("cedula_admin"));
        row.setIdRuta(rs.getObject("id_ruta", Integer.class));
        row.setPlacaTractocamion(rs.getString("placa_tractocamion"));
        row.setPlacaSemirremolque(rs.getString("placa_semirremolque"));
        row.setCedulaConductor(rs.getString("cedula_conductor"));
        row.setNumeroManifiestoRndc(rs.getString("numero_manifiesto_rndc"));
        row.setFechaCreacion(rs.getObject("fecha_creacion", OffsetDateTime.class));
        row.setFechaInicio(rs.getObject("fecha_inicio", OffsetDateTime.class));
        row.setFechaFinalizacion(rs.getObject("fecha_finalizacion", OffsetDateTime.class));
        row.setEstadoManifiesto(rs.getString("estado_manifiesto"));
        return row;
    };

    public ManifiestoRepository(JdbcTemplate jdbc) {
        super(jdbc, "manifiesto", "/manifiestos", Manifiesto.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public Manifiesto save(Manifiesto row) {
        return jdbc.queryForObject("INSERT INTO manifiesto (id_pago_proveedor, cedula_admin, id_ruta, placa_tractocamion, placa_semirremolque, cedula_conductor, numero_manifiesto_rndc, fecha_creacion, fecha_inicio, fecha_finalizacion, estado_manifiesto) VALUES (?, ?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), ?, ?, COALESCE(?, 'programado')) RETURNING id_manifiesto, id_pago_proveedor, cedula_admin, id_ruta, placa_tractocamion, placa_semirremolque, cedula_conductor, numero_manifiesto_rndc, fecha_creacion, fecha_inicio, fecha_finalizacion, estado_manifiesto", MAPPER, row.getIdPagoProveedor(), row.getCedulaAdmin(), row.getIdRuta(), row.getPlacaTractocamion(), row.getPlacaSemirremolque(), row.getCedulaConductor(), row.getNumeroManifiestoRndc(), row.getFechaCreacion(), row.getFechaInicio(), row.getFechaFinalizacion(), row.getEstadoManifiesto());
    }

    @Override
    public java.util.Optional<Manifiesto> update(Manifiesto row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_pago_proveedor")) { columns.add("id_pago_proveedor = ?"); values.add(row.getIdPagoProveedor()); }
        if (allowed.contains("cedula_admin")) { columns.add("cedula_admin = ?"); values.add(row.getCedulaAdmin()); }
        if (allowed.contains("id_ruta")) { columns.add("id_ruta = ?"); values.add(row.getIdRuta()); }
        if (allowed.contains("placa_tractocamion")) { columns.add("placa_tractocamion = ?"); values.add(row.getPlacaTractocamion()); }
        if (allowed.contains("placa_semirremolque")) { columns.add("placa_semirremolque = ?"); values.add(row.getPlacaSemirremolque()); }
        if (allowed.contains("cedula_conductor")) { columns.add("cedula_conductor = ?"); values.add(row.getCedulaConductor()); }
        if (allowed.contains("numero_manifiesto_rndc")) { columns.add("numero_manifiesto_rndc = ?"); values.add(row.getNumeroManifiestoRndc()); }
        if (allowed.contains("fecha_inicio")) { columns.add("fecha_inicio = ?"); values.add(row.getFechaInicio()); }
        if (allowed.contains("fecha_finalizacion")) { columns.add("fecha_finalizacion = ?"); values.add(row.getFechaFinalizacion()); }
        if (allowed.contains("estado_manifiesto")) { columns.add("estado_manifiesto = ?"); values.add(row.getEstadoManifiesto()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE manifiesto SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_manifiesto, id_pago_proveedor, cedula_admin, id_ruta, placa_tractocamion, placa_semirremolque, cedula_conductor, numero_manifiesto_rndc, fecha_creacion, fecha_inicio, fecha_finalizacion, estado_manifiesto", MAPPER, values.toArray()).stream().findFirst();
    }
}
