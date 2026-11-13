package com.transportemanints.model.territorio;

/** Fila de la tabla municipio. */
public class Municipio {

    private Integer idMunicipio;
    private String nombre;
    private Integer idDepartamento;

    public Municipio() { }

    public Integer getIdMunicipio() { return idMunicipio; }
    public void setIdMunicipio(Integer idMunicipio) { this.idMunicipio = idMunicipio; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public Integer getIdDepartamento() { return idDepartamento; }
    public void setIdDepartamento(Integer idDepartamento) { this.idDepartamento = idDepartamento; }

}
