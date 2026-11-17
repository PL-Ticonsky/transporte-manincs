package com.transportemanints.model.identidad;

import java.time.OffsetDateTime;

/** Fila de la tabla propietario. */
public class Propietario {

    private String cedula;
    private OffsetDateTime fechaRegistro;

    public Propietario() { }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

}
