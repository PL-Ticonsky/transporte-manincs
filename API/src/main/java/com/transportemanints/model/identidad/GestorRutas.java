package com.transportemanints.model.identidad;

import java.time.OffsetDateTime;

/** Fila de la tabla gestor_rutas. */
public class GestorRutas {

    private String cedula;
    private OffsetDateTime fechaAsignacion;

    public GestorRutas() { }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public OffsetDateTime getFechaAsignacion() { return fechaAsignacion; }
    public void setFechaAsignacion(OffsetDateTime fechaAsignacion) { this.fechaAsignacion = fechaAsignacion; }

}
