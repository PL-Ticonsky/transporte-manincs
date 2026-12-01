package com.transportemanints.controller.auditoria.auditoria_comercial;

import com.transportemanints.model.auditoria.auditoria_comercial.AuditBodega;
import com.transportemanints.repository.auditoria.auditoria_comercial.AuditBodegaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/bodega")
public class AuditBodegaController {
    private final AuditBodegaRepository repo;
    private final TransporteService service;
    public AuditBodegaController(AuditBodegaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditBodega> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditBodega buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
