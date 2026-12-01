package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditAnalista;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditAnalistaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/analista")
public class AuditAnalistaController {
    private final AuditAnalistaRepository repo;
    private final TransporteService service;
    public AuditAnalistaController(AuditAnalistaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditAnalista> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditAnalista buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
