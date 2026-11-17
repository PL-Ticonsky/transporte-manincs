package com.transportemanints.model.operacion;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla ruta. */
public class Ruta {

    private Integer idRuta;
    private Integer idMunicipioOrigen;
    private Integer idMunicipioDestino;
    private BigDecimal distanciaTotalKm;
    private BigDecimal tiempoEstimadoMin;
    private BigDecimal costoEstimado;
    private OffsetDateTime fechaCalculo;
    private String algoritmoUtilizado;
    private String versionGrafo;
    private String estadoRuta;
    private String geometriaJson;

    public Ruta() { }

    public Integer getIdRuta() { return idRuta; }
    public void setIdRuta(Integer idRuta) { this.idRuta = idRuta; }

    public Integer getIdMunicipioOrigen() { return idMunicipioOrigen; }
    public void setIdMunicipioOrigen(Integer idMunicipioOrigen) { this.idMunicipioOrigen = idMunicipioOrigen; }

    public Integer getIdMunicipioDestino() { return idMunicipioDestino; }
    public void setIdMunicipioDestino(Integer idMunicipioDestino) { this.idMunicipioDestino = idMunicipioDestino; }

    public BigDecimal getDistanciaTotalKm() { return distanciaTotalKm; }
    public void setDistanciaTotalKm(BigDecimal distanciaTotalKm) { this.distanciaTotalKm = distanciaTotalKm; }

    public BigDecimal getTiempoEstimadoMin() { return tiempoEstimadoMin; }
    public void setTiempoEstimadoMin(BigDecimal tiempoEstimadoMin) { this.tiempoEstimadoMin = tiempoEstimadoMin; }

    public BigDecimal getCostoEstimado() { return costoEstimado; }
    public void setCostoEstimado(BigDecimal costoEstimado) { this.costoEstimado = costoEstimado; }

    public OffsetDateTime getFechaCalculo() { return fechaCalculo; }
    public void setFechaCalculo(OffsetDateTime fechaCalculo) { this.fechaCalculo = fechaCalculo; }

    public String getAlgoritmoUtilizado() { return algoritmoUtilizado; }
    public void setAlgoritmoUtilizado(String algoritmoUtilizado) { this.algoritmoUtilizado = algoritmoUtilizado; }

    public String getVersionGrafo() { return versionGrafo; }
    public void setVersionGrafo(String versionGrafo) { this.versionGrafo = versionGrafo; }

    public String getEstadoRuta() { return estadoRuta; }
    public void setEstadoRuta(String estadoRuta) { this.estadoRuta = estadoRuta; }

    public String getGeometriaJson() { return geometriaJson; }
    public void setGeometriaJson(String geometriaJson) { this.geometriaJson = geometriaJson; }

}
