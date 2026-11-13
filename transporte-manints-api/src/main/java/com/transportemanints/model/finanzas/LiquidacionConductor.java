package com.transportemanints.model.finanzas;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla liquidacion_conductor. */
public class LiquidacionConductor {

    private Integer idLiquidacionConductor;
    private Integer idManifiesto;
    private BigDecimal valorBaseCarga;
    private BigDecimal porcentajeConductor;
    private BigDecimal valorComision;
    private BigDecimal descuentos;
    private BigDecimal valorFinal;
    private OffsetDateTime fechaLiquidacion;
    private OffsetDateTime fechaPago;
    private String estadoPago;

    public LiquidacionConductor() { }

    public Integer getIdLiquidacionConductor() { return idLiquidacionConductor; }
    public void setIdLiquidacionConductor(Integer idLiquidacionConductor) { this.idLiquidacionConductor = idLiquidacionConductor; }

    public Integer getIdManifiesto() { return idManifiesto; }
    public void setIdManifiesto(Integer idManifiesto) { this.idManifiesto = idManifiesto; }

    public BigDecimal getValorBaseCarga() { return valorBaseCarga; }
    public void setValorBaseCarga(BigDecimal valorBaseCarga) { this.valorBaseCarga = valorBaseCarga; }

    public BigDecimal getPorcentajeConductor() { return porcentajeConductor; }
    public void setPorcentajeConductor(BigDecimal porcentajeConductor) { this.porcentajeConductor = porcentajeConductor; }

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
