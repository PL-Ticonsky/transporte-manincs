package com.transportemanints.repository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.*;

@Repository
public class IdempotenciaRepository {
    private final JdbcTemplate jdbc;
    public IdempotenciaRepository(JdbcTemplate jdbc) { this.jdbc=jdbc; }
    public boolean reservar(UUID key,String hash) {
        return jdbc.update("INSERT INTO public.api_idempotencia(cedula,clave,huella) VALUES(session_user::text,?,?) ON CONFLICT(cedula,clave) DO NOTHING",key,hash)==1;
    }
    public Map<String,Object> consultar(UUID key) {
        return jdbc.queryForMap("SELECT huella,respuesta FROM public.api_idempotencia WHERE cedula=session_user::text AND clave=?",key);
    }
    public void completar(UUID key,String response) {
        jdbc.update("UPDATE public.api_idempotencia SET respuesta=? WHERE cedula=session_user::text AND clave=?",response,key);
    }
}
