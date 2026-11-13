package com.transportemanints.model.identidad;

import java.time.LocalDate;

/** Fila de la tabla conductor. */
public class Conductor {

    private String cedula;
    private String numeroLicencia;
    private String categoriaLicencia;
    private LocalDate fechaVencimientoLicencia;
    private String estadoHabilitacion;

    public Conductor() { }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public String getNumeroLicencia() { return numeroLicencia; }
    public void setNumeroLicencia(String numeroLicencia) { this.numeroLicencia = numeroLicencia; }

    public String getCategoriaLicencia() { return categoriaLicencia; }
    public void setCategoriaLicencia(String categoriaLicencia) { this.categoriaLicencia = categoriaLicencia; }

    public LocalDate getFechaVencimientoLicencia() { return fechaVencimientoLicencia; }
    public void setFechaVencimientoLicencia(LocalDate fechaVencimientoLicencia) { this.fechaVencimientoLicencia = fechaVencimientoLicencia; }

    public String getEstadoHabilitacion() { return estadoHabilitacion; }
    public void setEstadoHabilitacion(String estadoHabilitacion) { this.estadoHabilitacion = estadoHabilitacion; }

}
