package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditConductor;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditConductorRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/conductor")
public class AuditConductorController {
    private final AuditConductorRepository repo;
    private final TransporteService service;
    public AuditConductorController(AuditConductorRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditConductor> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditConductor buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
