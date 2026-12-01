package com.transportemanints.controller.auditoria.auditoria_finanzas;

import com.transportemanints.model.auditoria.auditoria_finanzas.AuditSalarioBase;
import com.transportemanints.repository.auditoria.auditoria_finanzas.AuditSalarioBaseRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/salario-base")
public class AuditSalarioBaseController {
    private final AuditSalarioBaseRepository repo;
    private final TransporteService service;
    public AuditSalarioBaseController(AuditSalarioBaseRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditSalarioBase> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditSalarioBase buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
