package com.transportemanints.model.comercial;

import java.math.BigDecimal;

/** Fila de la tabla tipo_carga. */
public class TipoCarga {

    private Integer idTipoCarga;
    private String codigoCarga;
    private String descripcion;
    private Boolean requiereRefrigeracion;
    private BigDecimal precioKgKm;
    private Boolean activo;

    public TipoCarga() { }

    public Integer getIdTipoCarga() { return idTipoCarga; }
    public void setIdTipoCarga(Integer idTipoCarga) { this.idTipoCarga = idTipoCarga; }

    public String getCodigoCarga() { return codigoCarga; }
    public void setCodigoCarga(String codigoCarga) { this.codigoCarga = codigoCarga; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public Boolean getRequiereRefrigeracion() { return requiereRefrigeracion; }
    public void setRequiereRefrigeracion(Boolean requiereRefrigeracion) { this.requiereRefrigeracion = requiereRefrigeracion; }

    public BigDecimal getPrecioKgKm() { return precioKgKm; }
    public void setPrecioKgKm(BigDecimal precioKgKm) { this.precioKgKm = precioKgKm; }

    public Boolean getActivo() { return activo; }
    public void setActivo(Boolean activo) { this.activo = activo; }

}
