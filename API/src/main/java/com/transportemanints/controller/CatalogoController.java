package com.transportemanints.controller;
import com.transportemanints.config.IdentidadConexion;
import com.transportemanints.service.CatalogoService;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api")
public class CatalogoController {
    private final CatalogoService service;
    public CatalogoController(CatalogoService service) { this.service=service; }
    @GetMapping("/sesion")
    public IdentidadConexion.Usuario sesion() { return IdentidadConexion.identidad(); }
    @GetMapping("/catalogo")
    public List<Map<String,Object>> catalogo() {
        return service.listar();
    }
}
