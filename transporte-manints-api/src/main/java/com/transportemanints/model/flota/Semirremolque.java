package com.transportemanints.model.flota;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

/** Fila de la tabla semirremolque. */
public class Semirremolque {

    private String placa;
    private String cedulaPropietario;
    private String numeroLicenciaTransito;
    private String marca;
    private String modelo;
    private Integer anioFabricacion;
    private Integer numeroEjes;
    private BigDecimal pesoVacioKg;
    private BigDecimal capacidadCargaKg;
    private String tipoSemirremolque;
    private Boolean refrigerado;
    private BigDecimal diametroPernoReyPulg;
    private BigDecimal alturaAcoplamientoMm;
    private String estadoOperativo;
    private OffsetDateTime fechaRegistro;

    public Semirremolque() { }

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

    public BigDecimal getPesoVacioKg() { return pesoVacioKg; }
    public void setPesoVacioKg(BigDecimal pesoVacioKg) { this.pesoVacioKg = pesoVacioKg; }

    public BigDecimal getCapacidadCargaKg() { return capacidadCargaKg; }
    public void setCapacidadCargaKg(BigDecimal capacidadCargaKg) { this.capacidadCargaKg = capacidadCargaKg; }

    public String getTipoSemirremolque() { return tipoSemirremolque; }
    public void setTipoSemirremolque(String tipoSemirremolque) { this.tipoSemirremolque = tipoSemirremolque; }

    public Boolean getRefrigerado() { return refrigerado; }
    public void setRefrigerado(Boolean refrigerado) { this.refrigerado = refrigerado; }

    public BigDecimal getDiametroPernoReyPulg() { return diametroPernoReyPulg; }
    public void setDiametroPernoReyPulg(BigDecimal diametroPernoReyPulg) { this.diametroPernoReyPulg = diametroPernoReyPulg; }

    public BigDecimal getAlturaAcoplamientoMm() { return alturaAcoplamientoMm; }
    public void setAlturaAcoplamientoMm(BigDecimal alturaAcoplamientoMm) { this.alturaAcoplamientoMm = alturaAcoplamientoMm; }

    public String getEstadoOperativo() { return estadoOperativo; }
    public void setEstadoOperativo(String estadoOperativo) { this.estadoOperativo = estadoOperativo; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

}
