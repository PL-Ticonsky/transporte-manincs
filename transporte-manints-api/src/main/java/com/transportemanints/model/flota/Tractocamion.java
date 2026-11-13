package com.transportemanints.model.flota;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla tractocamion. */
public class Tractocamion {

    private String placa;
    private String cedulaPropietario;
    private String numeroLicenciaTransito;
    private String marca;
    private String modelo;
    private Integer anioFabricacion;
    private Integer numeroEjes;
    private Integer cilindrajeCc;
    private BigDecimal capacidadCombustibleGal;
    private BigDecimal pesoVacioKg;
    private BigDecimal capacidadArrastreKg;
    private BigDecimal capacidadQuintaRuedaKg;
    private BigDecimal diametroQuintaRuedaPulg;
    private BigDecimal alturaQuintaRuedaMm;
    private String estadoOperativo;
    private OffsetDateTime fechaRegistro;

    public Tractocamion() { }

    public String getPlaca() { return placa; }
    public void setPlaca(String placa) { this.placa = placa; }

    public String getCedulaPropietario() { return cedulaPropietario; }
    public void setCedulaPropietario(String cedulaPropietario) { this.cedulaPropietario = cedulaPropietario; }

    public String getNumeroLicenciaTransito() { return numeroLicenciaTransito; }
    public void setNumeroLicenciaTransito(String numeroLicenciaTransito) { this.numeroLicenciaTransito = numeroLicenciaTransito; }

    public String getMarca() { return marca; }
    public void setMarca(String marca) { this.marca = marca; }

    public String getModelo() { return modelo; }
    public void setModelo(String modelo) { this.modelo = modelo; }

    public Integer getAnioFabricacion() { return anioFabricacion; }
    public void setAnioFabricacion(Integer anioFabricacion) { this.anioFabricacion = anioFabricacion; }

    public Integer getNumeroEjes() { return numeroEjes; }
    public void setNumeroEjes(Integer numeroEjes) { this.numeroEjes = numeroEjes; }

    public Integer getCilindrajeCc() { return cilindrajeCc; }
    public void setCilindrajeCc(Integer cilindrajeCc) { this.cilindrajeCc = cilindrajeCc; }

    public BigDecimal getCapacidadCombustibleGal() { return capacidadCombustibleGal; }
    public void setCapacidadCombustibleGal(BigDecimal capacidadCombustibleGal) { this.capacidadCombustibleGal = capacidadCombustibleGal; }

    public BigDecimal getPesoVacioKg() { return pesoVacioKg; }
    public void setPesoVacioKg(BigDecimal pesoVacioKg) { this.pesoVacioKg = pesoVacioKg; }

    public BigDecimal getCapacidadArrastreKg() { return capacidadArrastreKg; }
    public void setCapacidadArrastreKg(BigDecimal capacidadArrastreKg) { this.capacidadArrastreKg = capacidadArrastreKg; }

    public BigDecimal getCapacidadQuintaRuedaKg() { return capacidadQuintaRuedaKg; }
    public void setCapacidadQuintaRuedaKg(BigDecimal capacidadQuintaRuedaKg) { this.capacidadQuintaRuedaKg = capacidadQuintaRuedaKg; }

    public BigDecimal getDiametroQuintaRuedaPulg() { return diametroQuintaRuedaPulg; }
    public void setDiametroQuintaRuedaPulg(BigDecimal diametroQuintaRuedaPulg) { this.diametroQuintaRuedaPulg = diametroQuintaRuedaPulg; }

    public BigDecimal getAlturaQuintaRuedaMm() { return alturaQuintaRuedaMm; }
    public void setAlturaQuintaRuedaMm(BigDecimal alturaQuintaRuedaMm) { this.alturaQuintaRuedaMm = alturaQuintaRuedaMm; }

    public String getEstadoOperativo() { return estadoOperativo; }
    public void setEstadoOperativo(String estadoOperativo) { this.estadoOperativo = estadoOperativo; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

}
