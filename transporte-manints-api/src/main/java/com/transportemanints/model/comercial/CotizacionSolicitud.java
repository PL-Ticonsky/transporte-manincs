package com.transportemanints.model.comercial;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla cotizacion_solicitud. */
public class CotizacionSolicitud {

    private Integer idCotizacion;
    private Integer idSolicitud;
    private String cedulaAnalista;
    private BigDecimal tarifaKgKm;
    private BigDecimal pesoCotizadoKg;
    private BigDecimal distanciaEstimadaKm;
    private BigDecimal duracionEstimadaHoras;
    private BigDecimal valorTotal;
    private OffsetDateTime fechaCotizacion;
    private OffsetDateTime fechaVencimiento;
    private String estadoCotizacion;

    public CotizacionSolicitud() { }

    public Integer getIdCotizacion() { return idCotizacion; }
    public void setIdCotizacion(Integer idCotizacion) { this.idCotizacion = idCotizacion; }

    public Integer getIdSolicitud() { return idSolicitud; }
    public void setIdSolicitud(Integer idSolicitud) { this.idSolicitud = idSolicitud; }

    public String getCedulaAnalista() { return cedulaAnalista; }
    public void setCedulaAnalista(String cedulaAnalista) { this.cedulaAnalista = cedulaAnalista; }

    public BigDecimal getTarifaKgKm() { return tarifaKgKm; }
    public void setTarifaKgKm(BigDecimal tarifaKgKm) { this.tarifaKgKm = tarifaKgKm; }

    public BigDecimal getPesoCotizadoKg() { return pesoCotizadoKg; }
    public void setPesoCotizadoKg(BigDecimal pesoCotizadoKg) { this.pesoCotizadoKg = pesoCotizadoKg; }

    public BigDecimal getDistanciaEstimadaKm() { return distanciaEstimadaKm; }
    public void setDistanciaEstimadaKm(BigDecimal distanciaEstimadaKm) { this.distanciaEstimadaKm = distanciaEstimadaKm; }

    public BigDecimal getDuracionEstimadaHoras() { return duracionEstimadaHoras; }
    public void setDuracionEstimadaHoras(BigDecimal duracionEstimadaHoras) { this.duracionEstimadaHoras = duracionEstimadaHoras; }

    public BigDecimal getValorTotal() { return valorTotal; }
    public void setValorTotal(BigDecimal valorTotal) { this.valorTotal = valorTotal; }

    public OffsetDateTime getFechaCotizacion() { return fechaCotizacion; }
    public void setFechaCotizacion(OffsetDateTime fechaCotizacion) { this.fechaCotizacion = fechaCotizacion; }

    public OffsetDateTime getFechaVencimiento() { return fechaVencimiento; }
    public void setFechaVencimiento(OffsetDateTime fechaVencimiento) { this.fechaVencimiento = fechaVencimiento; }

    public String getEstadoCotizacion() { return estadoCotizacion; }
    public void setEstadoCotizacion(String estadoCotizacion) { this.estadoCotizacion = estadoCotizacion; }

}
