package com.transportemanints.controller.auditoria.auditoria_flota;

import com.transportemanints.model.auditoria.auditoria_flota.AuditSemirremolque;
import com.transportemanints.repository.auditoria.auditoria_flota.AuditSemirremolqueRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/semirremolque")
public class AuditSemirremolqueController {
    private final AuditSemirremolqueRepository repo;
    private final TransporteService service;
    public AuditSemirremolqueController(AuditSemirremolqueRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditSemirremolque> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditSemirremolque buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
