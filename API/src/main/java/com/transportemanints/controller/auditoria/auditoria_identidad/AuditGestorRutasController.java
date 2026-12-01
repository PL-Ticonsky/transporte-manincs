package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditGestorRutas;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditGestorRutasRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/gestor-rutas")
public class AuditGestorRutasController {
    private final AuditGestorRutasRepository repo;
    private final TransporteService service;
    public AuditGestorRutasController(AuditGestorRutasRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditGestorRutas> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditGestorRutas buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
