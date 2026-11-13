package com.transportemanints.model.operacion;

import java.time.OffsetDateTime;

/** Fila de la tabla manifiesto. */
public class Manifiesto {

    private Integer idManifiesto;
    private Integer idPagoProveedor;
    private String cedulaAdmin;
    private Integer idRuta;
    private String placaTractocamion;
    private String placaSemirremolque;
    private String cedulaConductor;
    private String numeroManifiestoRndc;
    private OffsetDateTime fechaCreacion;
    private OffsetDateTime fechaInicio;
    private OffsetDateTime fechaFinalizacion;
    private String estadoManifiesto;

    public Manifiesto() { }

    public Integer getIdManifiesto() { return idManifiesto; }
    public void setIdManifiesto(Integer idManifiesto) { this.idManifiesto = idManifiesto; }

    public Integer getIdPagoProveedor() { return idPagoProveedor; }
    public void setIdPagoProveedor(Integer idPagoProveedor) { this.idPagoProveedor = idPagoProveedor; }

    public String getCedulaAdmin() { return cedulaAdmin; }
    public void setCedulaAdmin(String cedulaAdmin) { this.cedulaAdmin = cedulaAdmin; }

    public Integer getIdRuta() { return idRuta; }
    public void setIdRuta(Integer idRuta) { this.idRuta = idRuta; }

    public String getPlacaTractocamion() { return placaTractocamion; }
    public void setPlacaTractocamion(String placaTractocamion) { this.placaTractocamion = placaTractocamion; }

    public String getPlacaSemirremolque() { return placaSemirremolque; }
    public void setPlacaSemirremolque(String placaSemirremolque) { this.placaSemirremolque = placaSemirremolque; }

    public String getCedulaConductor() { return cedulaConductor; }
    public void setCedulaConductor(String cedulaConductor) { this.cedulaConductor = cedulaConductor; }

    public String getNumeroManifiestoRndc() { return numeroManifiestoRndc; }
    public void setNumeroManifiestoRndc(String numeroManifiestoRndc) { this.numeroManifiestoRndc = numeroManifiestoRndc; }

    public OffsetDateTime getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(OffsetDateTime fechaCreacion) { this.fechaCreacion = fechaCreacion; }

    public OffsetDateTime getFechaInicio() { return fechaInicio; }
    public void setFechaInicio(OffsetDateTime fechaInicio) { this.fechaInicio = fechaInicio; }

    public OffsetDateTime getFechaFinalizacion() { return fechaFinalizacion; }
    public void setFechaFinalizacion(OffsetDateTime fechaFinalizacion) { this.fechaFinalizacion = fechaFinalizacion; }

    public String getEstadoManifiesto() { return estadoManifiesto; }
    public void setEstadoManifiesto(String estadoManifiesto) { this.estadoManifiesto = estadoManifiesto; }

}
