package com.transportemanints.model.comercial;

import java.time.OffsetDateTime;

/** Fila de la tabla bodega. */
public class Bodega {

    private Integer idBodega;
    private String nitProveedor;
    private String cedulaGerente;
    private String direccion;
    private Integer idMunicipio;
    private String nombreBodega;
    private OffsetDateTime fechaRegistro;
    private Boolean activa;

    public Bodega() { }

    public Integer getIdBodega() { return idBodega; }
    public void setIdBodega(Integer idBodega) { this.idBodega = idBodega; }

    public String getNitProveedor() { return nitProveedor; }
    public void setNitProveedor(String nitProveedor) { this.nitProveedor = nitProveedor; }

    public String getCedulaGerente() { return cedulaGerente; }
    public void setCedulaGerente(String cedulaGerente) { this.cedulaGerente = cedulaGerente; }

    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }

    public Integer getIdMunicipio() { return idMunicipio; }
    public void setIdMunicipio(Integer idMunicipio) { this.idMunicipio = idMunicipio; }

    public String getNombreBodega() { return nombreBodega; }
    public void setNombreBodega(String nombreBodega) { this.nombreBodega = nombreBodega; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

    public Boolean getActiva() { return activa; }
    public void setActiva(Boolean activa) { this.activa = activa; }

}
