package com.transportemanints.model.flota;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;

/** Fila de la tabla arriendo_semirremolque. */
public class ArriendoSemirremolque {

    private Integer idArriendoSemirremolque;
    private String placaSemirremolque;
    private BigDecimal valorArriendo;
    private String periodicidad;
    private LocalDate fechaInicio;
    private LocalDate fechaFin;
    private OffsetDateTime fechaPago;
    private String estadoPago;

    public ArriendoSemirremolque() { }

    public Integer getIdArriendoSemirremolque() { return idArriendoSemirremolque; }
    public void setIdArriendoSemirremolque(Integer idArriendoSemirremolque) { this.idArriendoSemirremolque = idArriendoSemirremolque; }

    public String getPlacaSemirremolque() { return placaSemirremolque; }
    public void setPlacaSemirremolque(String placaSemirremolque) { this.placaSemirremolque = placaSemirremolque; }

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
