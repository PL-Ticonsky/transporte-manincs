package com.transportemanints.model.identidad;

import java.time.OffsetDateTime;

/** Fila de la tabla analista. */
public class Analista {

    private String cedula;
    private OffsetDateTime fechaAsignacion;

    public Analista() { }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public OffsetDateTime getFechaAsignacion() { return fechaAsignacion; }
    public void setFechaAsignacion(OffsetDateTime fechaAsignacion) { this.fechaAsignacion = fechaAsignacion; }

}
