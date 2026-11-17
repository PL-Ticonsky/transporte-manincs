package com.transportemanints.model.comercial;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla solicitud. */
public class Solicitud {

    private Integer idSolicitud;
    private Integer idBodegaOrigen;
    private Integer idMunicipioDestino;
    private Integer idTipoCarga;
    private String direccionDestino;
    private BigDecimal pesoCargaKg;
    private String descripcionMercancia;
    private OffsetDateTime fechaCreacion;
    private OffsetDateTime fechaRecoleccionSolicitada;
    private OffsetDateTime fechaEntregaEstimada;
    private String estadoSolicitud;
    private String observaciones;

    public Solicitud() { }

    public Integer getIdSolicitud() { return idSolicitud; }
    public void setIdSolicitud(Integer idSolicitud) { this.idSolicitud = idSolicitud; }

    public Integer getIdBodegaOrigen() { return idBodegaOrigen; }
    public void setIdBodegaOrigen(Integer idBodegaOrigen) { this.idBodegaOrigen = idBodegaOrigen; }

    public Integer getIdMunicipioDestino() { return idMunicipioDestino; }
    public void setIdMunicipioDestino(Integer idMunicipioDestino) { this.idMunicipioDestino = idMunicipioDestino; }

    public Integer getIdTipoCarga() { return idTipoCarga; }
    public void setIdTipoCarga(Integer idTipoCarga) { this.idTipoCarga = idTipoCarga; }

    public String getDireccionDestino() { return direccionDestino; }
    public void setDireccionDestino(String direccionDestino) { this.direccionDestino = direccionDestino; }

    public BigDecimal getPesoCargaKg() { return pesoCargaKg; }
    public void setPesoCargaKg(BigDecimal pesoCargaKg) { this.pesoCargaKg = pesoCargaKg; }

    public String getDescripcionMercancia() { return descripcionMercancia; }
    public void setDescripcionMercancia(String descripcionMercancia) { this.descripcionMercancia = descripcionMercancia; }

    public OffsetDateTime getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(OffsetDateTime fechaCreacion) { this.fechaCreacion = fechaCreacion; }

    public OffsetDateTime getFechaRecoleccionSolicitada() { return fechaRecoleccionSolicitada; }
    public void setFechaRecoleccionSolicitada(OffsetDateTime fechaRecoleccionSolicitada) { this.fechaRecoleccionSolicitada = fechaRecoleccionSolicitada; }

    public OffsetDateTime getFechaEntregaEstimada() { return fechaEntregaEstimada; }
    public void setFechaEntregaEstimada(OffsetDateTime fechaEntregaEstimada) { this.fechaEntregaEstimada = fechaEntregaEstimada; }

    public String getEstadoSolicitud() { return estadoSolicitud; }
    public void setEstadoSolicitud(String estadoSolicitud) { this.estadoSolicitud = estadoSolicitud; }

    public String getObservaciones() { return observaciones; }
    public void setObservaciones(String observaciones) { this.observaciones = observaciones; }

}
