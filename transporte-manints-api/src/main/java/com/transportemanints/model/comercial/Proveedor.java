package com.transportemanints.model.comercial;

import java.time.OffsetDateTime;

/** Fila de la tabla proveedor. */
public class Proveedor {

    private String nit;
    private String nombreEmpresa;
    private String direccionSedePrincipal;
    private Integer idMunicipio;
    private String telefono;
    private String correoContacto;
    private OffsetDateTime fechaRegistro;
    private Boolean activo;

    public Proveedor() { }

    public String getNit() { return nit; }
    public void setNit(String nit) { this.nit = nit; }

    public String getNombreEmpresa() { return nombreEmpresa; }
    public void setNombreEmpresa(String nombreEmpresa) { this.nombreEmpresa = nombreEmpresa; }

    public String getDireccionSedePrincipal() { return direccionSedePrincipal; }
    public void setDireccionSedePrincipal(String direccionSedePrincipal) { this.direccionSedePrincipal = direccionSedePrincipal; }

    public Integer getIdMunicipio() { return idMunicipio; }
    public void setIdMunicipio(Integer idMunicipio) { this.idMunicipio = idMunicipio; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public String getCorreoContacto() { return correoContacto; }
    public void setCorreoContacto(String correoContacto) { this.correoContacto = correoContacto; }

    public OffsetDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(OffsetDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

    public Boolean getActivo() { return activo; }
    public void setActivo(Boolean activo) { this.activo = activo; }

}
