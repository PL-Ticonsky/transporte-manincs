package com.transportemanints.config;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import javax.sql.DataSource;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.*;
import java.util.*;

@Component
public class AutenticacionPostgres extends OncePerRequestFilter {
    private final DataSource source;
    public AutenticacionPostgres(DataSource source) { this.source=source; }
    @Override protected void doFilterInternal(HttpServletRequest req,HttpServletResponse res,FilterChain chain) throws ServletException,IOException {
        res.setHeader("X-Content-Type-Options","nosniff");
        res.setHeader("Referrer-Policy","same-origin");
        res.setHeader("Content-Security-Policy","default-src 'self'; script-src 'self'; style-src 'self'; object-src 'none'; base-uri 'none'; frame-ancestors 'none'");
        String path=req.getServletPath();
        if(Set.of("/","/index.html","/app.js","/styles.css","/favicon.ico").contains(path)) { chain.doFilter(req,res); return; }
        res.setHeader("Cache-Control","no-store");
        String header=req.getHeader("Authorization");
        try {
            if(header==null || !header.startsWith("Basic ")) { reject(res,401,"NO_AUTENTICADO","Ingresa tu usuario de PostgreSQL y contraseña");return; }
            String plain;
            try { plain=new String(Base64.getDecoder().decode(header.substring(6)),StandardCharsets.UTF_8); }
            catch(IllegalArgumentException e) { reject(res,401,"CREDENCIALES_INVALIDAS","Credenciales inválidas");return; }
            int split=plain.indexOf(':');
            if(split<1 || split>128 || plain.length()>4096) { reject(res,401,"CREDENCIALES_INVALIDAS","Credenciales inválidas");return; }
            IdentidadConexion.iniciar(plain.substring(0,split),plain.substring(split+1));
            try(Connection c=source.getConnection()) {
                boolean technical;
                try(PreparedStatement s=c.prepareStatement("SELECT rolsuper FROM pg_catalog.pg_roles WHERE rolname=current_user");ResultSet r=s.executeQuery()) { r.next();technical=r.getBoolean(1); }
                String name=IdentidadConexion.usuario();
                if(!technical) {
                    try(PreparedStatement s=c.prepareStatement("SELECT nombres,apellidos,activo FROM usuario WHERE cedula=session_user::text");ResultSet r=s.executeQuery()) {
                        if(!r.next() || !r.getBoolean("activo")) { reject(res,403,"USUARIO_INACTIVO","El usuario no está habilitado");return; }
                        name=Objects.toString(r.getString(1),"")+" "+Objects.toString(r.getString(2),"");
                    }
                }
                List<String> roles=new ArrayList<>();
                if(technical) roles.add("administracion_tecnica");
                else try(PreparedStatement s=c.prepareStatement("SELECT rol FROM public.fn_roles_usuario(session_user::text)");ResultSet r=s.executeQuery()) { while(r.next())roles.add(r.getString(1)); }
                IdentidadConexion.identificar(new IdentidadConexion.Usuario(IdentidadConexion.usuario(),name.trim(),List.copyOf(roles),technical));
            } catch(SQLException e) {
                if(e.getSQLState()!=null && e.getSQLState().startsWith("28")) reject(res,401,"CREDENCIALES_INVALIDAS","Usuario o contraseña incorrectos");
                else if("42501".equals(e.getSQLState())) reject(res,403,"SIN_ACCESO","La cuenta no tiene acceso a la aplicación");
                else reject(res,503,"BASE_NO_DISPONIBLE","No fue posible conectar con la base de datos");
                return;
            }
            chain.doFilter(req,res);
        } finally { IdentidadConexion.limpiar(); }
    }
    private void reject(HttpServletResponse res,int status,String code,String message) throws IOException {
        res.setStatus(status);res.setContentType("application/json;charset=UTF-8");
        res.getWriter().write("{\"codigo\":\""+code+"\",\"error\":\""+message+"\"}");
    }
}
