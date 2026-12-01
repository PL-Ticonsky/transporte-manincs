package com.transportemanints.config;

import java.util.List;

/** Request-scoped identity. Credentials never enter an HTTP response or a shared pool. */
public final class IdentidadConexion {
    private IdentidadConexion() { }
    public record Usuario(String cedula, String nombre, List<String> roles, boolean tecnico) { }
    private record Contexto(String usuario,String clave,Usuario identidad) { }
    private static final ThreadLocal<Contexto> ACTUAL=new ThreadLocal<>();
    public static void iniciar(String user,String password) { ACTUAL.set(new Contexto(user,password,null)); }
    public static void identificar(Usuario user) { Contexto c=ACTUAL.get();ACTUAL.set(new Contexto(c.usuario(),c.clave(),user)); }
    public static String usuario() { return contexto().usuario(); }
    public static String clave() { return contexto().clave(); }
    public static Usuario identidad() { return contexto().identidad(); }
    public static void limpiar() { ACTUAL.remove(); }
    private static Contexto contexto() {
        Contexto c=ACTUAL.get();
        if(c==null) throw new IllegalStateException("No hay una identidad de conexión para esta petición");
        return c;
    }
}
