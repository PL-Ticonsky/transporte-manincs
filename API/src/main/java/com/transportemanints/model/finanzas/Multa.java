package com.transportemanints.model.finanzas;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;

/** Fila de la tabla multa. */
public class Multa {

    private Integer idMulta;
    private String cedulaUsuario;
    private String numeroReferencia;
    private String descripcion;
    private BigDecimal valorMulta;
    private LocalDate fechaImposicion;
    private LocalDate fechaVencimiento;
    private OffsetDateTime fechaPago;
    private String estadoMulta;
    private OffsetDateTime fechaRegistro;

    public Multa() { }

    public Integer getIdMulta() { return idMulta; }
    public void setIdMulta(Integer idMulta) { this.idMulta = idMulta; }

    public String getCedulaUsuario() { return cedulaUsuario; }
    public void setCedulaUsuario(String cedulaUsuario) { this.cedulaUsuario = cedulaUsuario; }

    public String getNumeroReferencia() { return numeroReferencia; }
    public void setNumeroReferencia(String numeroReferencia) { this.numeroReferencia = numeroReferencia; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public BigDecimal getValorMulta() { return valorMulta; }
    public void setValorMulta(BigDecimal valorMulta) { this.valorMulta = valorMulta; }

    public LocalDate getFechaImposicion() { return fechaImposicion; }
    public void setFechaImposicion(LocalDate fechaImposicion) { this.fechaImposicion = fechaImposicion; }

    public LocalDate getFechaVencimiento() { return fechaVencimiento; }
    public void setFechaVencimiento(LocalDate fechaVencimiento) { this.fechaVencimiento = fechaVencimiento; }

    public OffsetDateTime getFechaPago() { return fechaPago; }
    public void setFechaPago(OffsetDateTime fechaPago) { this.fechaPago = fechaPago; }

    public String getEstadoMulta() { return estadoMulta; }
    public void setEstadoMulta(String estadoMulta) { this.estadoMulta = estadoMulta; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

}
