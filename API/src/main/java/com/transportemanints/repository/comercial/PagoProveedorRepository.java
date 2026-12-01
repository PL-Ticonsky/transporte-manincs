package com.transportemanints.repository.comercial;

import com.transportemanints.model.comercial.PagoProveedor;
import com.transportemanints.repository.JdbcEntityRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.time.*;
import java.math.BigDecimal;

@Repository
public class PagoProveedorRepository extends JdbcEntityRepository<PagoProveedor> {
    private static final String SELECT = "SELECT id_pago_proveedor, id_cotizacion, nit_proveedor, estado_pago, fecha_pago FROM pago_proveedor";
    private static final String WHERE = "id_pago_proveedor = ?";
    private static final String ORDER = "id_pago_proveedor";
    private static final RowMapper<PagoProveedor> MAPPER = (rs, n) -> {
        PagoProveedor row = new PagoProveedor();
        row.setIdPagoProveedor(rs.getObject("id_pago_proveedor", Integer.class));
        row.setIdCotizacion(rs.getObject("id_cotizacion", Integer.class));
        row.setNitProveedor(rs.getString("nit_proveedor"));
        row.setEstadoPago(rs.getString("estado_pago"));
        row.setFechaPago(rs.getObject("fecha_pago", OffsetDateTime.class));
        return row;
    };

    public PagoProveedorRepository(JdbcTemplate jdbc) {
        super(jdbc, "pago_proveedor", "/pagos-proveedor", PagoProveedor.class, SELECT, WHERE, ORDER, MAPPER, false);
    }

    @Override
    public PagoProveedor save(PagoProveedor row) {
        return jdbc.queryForObject("INSERT INTO pago_proveedor (id_cotizacion, nit_proveedor, estado_pago, fecha_pago) VALUES (?, ?, COALESCE(?, 'pendiente'), ?) RETURNING id_pago_proveedor, id_cotizacion, nit_proveedor, estado_pago, fecha_pago", MAPPER, row.getIdCotizacion(), row.getNitProveedor(), row.getEstadoPago(), row.getFechaPago());
    }

    @Override
    public java.util.Optional<PagoProveedor> update(PagoProveedor row, Object... ids) {
        java.util.Set<String> allowed = updateColumns();
        java.util.List<String> columns = new java.util.ArrayList<>();
        java.util.List<Object> values = new java.util.ArrayList<>();
        if (allowed.contains("id_cotizacion")) { columns.add("id_cotizacion = ?"); values.add(row.getIdCotizacion()); }
        if (allowed.contains("nit_proveedor")) { columns.add("nit_proveedor = ?"); values.add(row.getNitProveedor()); }
        if (allowed.contains("estado_pago")) { columns.add("estado_pago = ?"); values.add(row.getEstadoPago()); }
        if (allowed.contains("fecha_pago")) { columns.add("fecha_pago = ?"); values.add(row.getFechaPago()); }
        if (columns.isEmpty()) throw new com.transportemanints.service.ProblemaNegocio(403,"SIN_PERMISO","No tienes permiso para actualizar este recurso");
        java.util.Collections.addAll(values, ids);
        return jdbc.query("UPDATE pago_proveedor SET "+String.join(", ",columns)+" WHERE "+WHERE+" RETURNING id_pago_proveedor, id_cotizacion, nit_proveedor, estado_pago, fecha_pago", MAPPER, values.toArray()).stream().findFirst();
    }
}
