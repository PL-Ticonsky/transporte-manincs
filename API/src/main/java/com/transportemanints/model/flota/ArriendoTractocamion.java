package com.transportemanints.model.flota;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;

/** Fila de la tabla arriendo_tractocamion. */
public class ArriendoTractocamion {

    private Integer idArriendoTractocamion;
    private String placaTractocamion;
    private BigDecimal valorArriendo;
    private String periodicidad;
    private LocalDate fechaInicio;
    private LocalDate fechaFin;
    private OffsetDateTime fechaPago;
    private String estadoPago;

    public ArriendoTractocamion() { }

    public Integer getIdArriendoTractocamion() { return idArriendoTractocamion; }
    public void setIdArriendoTractocamion(Integer idArriendoTractocamion) { this.idArriendoTractocamion = idArriendoTractocamion; }

    public String getPlacaTractocamion() { return placaTractocamion; }
    public void setPlacaTractocamion(String placaTractocamion) { this.placaTractocamion = placaTractocamion; }

    public BigDecimal getValorArriendo() { return valorArriendo; }
    public void setValorArriendo(BigDecimal valorArriendo) { this.valorArriendo = valorArriendo; }

    public String getPeriodicidad() { return periodicidad; }
    public void setPeriodicidad(String periodicidad) { this.periodicidad = periodicidad; }

    public LocalDate getFechaInicio() { return fechaInicio; }
    public void setFechaInicio(LocalDate fechaInicio) { this.fechaInicio = fechaInicio; }

    public LocalDate getFechaFin() { return fechaFin; }
    public void setFechaFin(LocalDate fechaFin) { this.fechaFin = fechaFin; }

    public OffsetDateTime getFechaPago() { return fechaPago; }
    public void setFechaPago(OffsetDateTime fechaPago) { this.fechaPago = fechaPago; }

    public String getEstadoPago() { return estadoPago; }
    public void setEstadoPago(String estadoPago) { this.estadoPago = estadoPago; }

}
