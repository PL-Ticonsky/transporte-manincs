package com.transportemanints.service;
public class ProblemaNegocio extends RuntimeException {
    private final int status;
    private final String codigo;
    public ProblemaNegocio(int status,String codigo,String mensaje) { super(mensaje);this.status=status;this.codigo=codigo; }
    public int status() { return status; }
    public String codigo() { return codigo; }
    public static ProblemaNegocio noEncontrado() { return new ProblemaNegocio(404,"NO_ENCONTRADO","El registro no existe o no está disponible para tu usuario"); }
    public static ProblemaNegocio regla(String message) { return new ProblemaNegocio(400,"REGLA_NEGOCIO",message); }
}
