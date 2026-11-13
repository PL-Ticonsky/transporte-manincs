package com.transportemanints.model.identidad;

import java.time.OffsetDateTime;

/** Fila de la tabla gerente. */
public class Gerente {

    private String cedula;
    private OffsetDateTime fechaVinculacion;
    private String estadoVinculacion;

    public Gerente() { }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public OffsetDateTime getFechaVinculacion() { return fechaVinculacion; }
    public void setFechaVinculacion(OffsetDateTime fechaVinculacion) { this.fechaVinculacion = fechaVinculacion; }

    public String getEstadoVinculacion() { return estadoVinculacion; }
    public void setEstadoVinculacion(String estadoVinculacion) { this.estadoVinculacion = estadoVinculacion; }

}
