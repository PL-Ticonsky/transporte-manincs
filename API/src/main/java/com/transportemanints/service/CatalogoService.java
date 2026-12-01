package com.transportemanints.service;
import com.transportemanints.repository.CatalogoRepository;
import com.transportemanints.controller.CatalogoDefiniciones;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.*;

@Service
public class CatalogoService {
    private final CatalogoRepository repo;
    public CatalogoService(CatalogoRepository repo) { this.repo=repo; }
    @Transactional(readOnly=true)
    public List<Map<String,Object>> listar() {
        List<Map<String,Object>> out=new ArrayList<>();
        for(Map<String,Object> definition:CatalogoDefiniciones.entidades()) {
            String table="public."+definition.get("tabla");
            Map<String,Object> row=new LinkedHashMap<>(definition);
            Map<String,Object> privileges=repo.permisos(table);
            if(Boolean.TRUE.equals(definition.get("soloLectura"))) { privileges.put("crear",false);privileges.put("actualizar",false);privileges.put("eliminar",false); }
            row.put("permisos",privileges);row.put("columnasActualizables",repo.columnasActualizables(table));out.add(row);
        }
        return out;
    }
}
