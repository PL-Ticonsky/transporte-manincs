package com.transportemanints.model.operacion;

import java.math.BigDecimal;

/** Fila de la tabla ruta_segmento. */
public class RutaSegmento {

    private Integer idRuta;
    private Integer ordenSegmento;
    private String idCarreteraNeo4j;
    private BigDecimal distanciaSegmentoKm;
    private BigDecimal tiempoEstimadoMin;
    private BigDecimal costoEstimadoSegmento;

    public RutaSegmento() { }

    public Integer getIdRuta() { return idRuta; }
    public void setIdRuta(Integer idRuta) { this.idRuta = idRuta; }

    public Integer getOrdenSegmento() { return ordenSegmento; }
    public void setOrdenSegmento(Integer ordenSegmento) { this.ordenSegmento = ordenSegmento; }

    public String getIdCarreteraNeo4j() { return idCarreteraNeo4j; }
    public void setIdCarreteraNeo4j(String idCarreteraNeo4j) { this.idCarreteraNeo4j = idCarreteraNeo4j; }

    public BigDecimal getDistanciaSegmentoKm() { return distanciaSegmentoKm; }
    public void setDistanciaSegmentoKm(BigDecimal distanciaSegmentoKm) { this.distanciaSegmentoKm = distanciaSegmentoKm; }

    public BigDecimal getTiempoEstimadoMin() { return tiempoEstimadoMin; }
    public void setTiempoEstimadoMin(BigDecimal tiempoEstimadoMin) { this.tiempoEstimadoMin = tiempoEstimadoMin; }

    public BigDecimal getCostoEstimadoSegmento() { return costoEstimadoSegmento; }
    public void setCostoEstimadoSegmento(BigDecimal costoEstimadoSegmento) { this.costoEstimadoSegmento = costoEstimadoSegmento; }

}
