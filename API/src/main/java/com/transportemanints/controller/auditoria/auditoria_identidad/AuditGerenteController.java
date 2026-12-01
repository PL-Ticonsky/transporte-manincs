package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditGerente;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditGerenteRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/gerente")
public class AuditGerenteController {
    private final AuditGerenteRepository repo;
    private final TransporteService service;
    public AuditGerenteController(AuditGerenteRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditGerente> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditGerente buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
