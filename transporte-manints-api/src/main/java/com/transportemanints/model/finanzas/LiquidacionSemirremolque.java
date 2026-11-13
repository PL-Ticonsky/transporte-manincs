package com.transportemanints.model.finanzas;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla liquidacion_semirremolque. */
public class LiquidacionSemirremolque {

    private Integer idLiquidacionSemirremolque;
    private Integer idManifiesto;
    private BigDecimal valorBase;
    private BigDecimal porcentajePropietario;
    private BigDecimal valorComision;
    private BigDecimal descuentos;
    private BigDecimal valorFinal;
    private OffsetDateTime fechaLiquidacion;
    private OffsetDateTime fechaPago;
    private String estadoPago;

    public LiquidacionSemirremolque() { }

    public Integer getIdLiquidacionSemirremolque() { return idLiquidacionSemirremolque; }
    public void setIdLiquidacionSemirremolque(Integer idLiquidacionSemirremolque) { this.idLiquidacionSemirremolque = idLiquidacionSemirremolque; }

    public Integer getIdManifiesto() { return idManifiesto; }
    public void setIdManifiesto(Integer idManifiesto) { this.idManifiesto = idManifiesto; }

    public BigDecimal getValorBase() { return valorBase; }
    public void setValorBase(BigDecimal valorBase) { this.valorBase = valorBase; }

    public BigDecimal getPorcentajePropietario() { return porcentajePropietario; }
    public void setPorcentajePropietario(BigDecimal porcentajePropietario) { this.porcentajePropietario = porcentajePropietario; }

    public BigDecimal getValorComision() { return valorComision; }
    public void setValorComision(BigDecimal valorComision) { this.valorComision = valorComision; }

    public BigDecimal getDescuentos() { return descuentos; }
    public void setDescuentos(BigDecimal descuentos) { this.descuentos = descuentos; }

    public BigDecimal getValorFinal() { return valorFinal; }
    public void setValorFinal(BigDecimal valorFinal) { this.valorFinal = valorFinal; }

    public OffsetDateTime getFechaLiquidacion() { return fechaLiquidacion; }
    public void setFechaLiquidacion(OffsetDateTime fechaLiquidacion) { this.fechaLiquidacion = fechaLiquidacion; }

    public OffsetDateTime getFechaPago() { return fechaPago; }
    public void setFechaPago(OffsetDateTime fechaPago) { this.fechaPago = fechaPago; }

    public String getEstadoPago() { return estadoPago; }
    public void setEstadoPago(String estadoPago) { this.estadoPago = estadoPago; }

}
