package com.transportemanints.model.comercial;

import java.time.OffsetDateTime;

/** Fila de la tabla pago_proveedor. */
public class PagoProveedor {

    private Integer idPagoProveedor;
    private Integer idCotizacion;
    private String nitProveedor;
    private String estadoPago;
    private OffsetDateTime fechaPago;

    public PagoProveedor() { }

    public Integer getIdPagoProveedor() { return idPagoProveedor; }
    public void setIdPagoProveedor(Integer idPagoProveedor) { this.idPagoProveedor = idPagoProveedor; }

    public Integer getIdCotizacion() { return idCotizacion; }
    public void setIdCotizacion(Integer idCotizacion) { this.idCotizacion = idCotizacion; }

    public String getNitProveedor() { return nitProveedor; }
    public void setNitProveedor(String nitProveedor) { this.nitProveedor = nitProveedor; }

    public String getEstadoPago() { return estadoPago; }
    public void setEstadoPago(String estadoPago) { this.estadoPago = estadoPago; }

    public OffsetDateTime getFechaPago() { return fechaPago; }
    public void setFechaPago(OffsetDateTime fechaPago) { this.fechaPago = fechaPago; }

}
