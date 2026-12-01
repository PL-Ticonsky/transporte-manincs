package com.transportemanints.controller.auditoria.auditoria_operacion;

import com.transportemanints.model.auditoria.auditoria_operacion.AuditRuta;
import com.transportemanints.repository.auditoria.auditoria_operacion.AuditRutaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/ruta")
public class AuditRutaController {
    private final AuditRutaRepository repo;
    private final TransporteService service;
    public AuditRutaController(AuditRutaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditRuta> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditRuta buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
