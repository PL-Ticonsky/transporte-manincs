package com.transportemanints.controller.auditoria.auditoria_operacion;

import com.transportemanints.model.auditoria.auditoria_operacion.AuditManifiesto;
import com.transportemanints.repository.auditoria.auditoria_operacion.AuditManifiestoRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/manifiesto")
public class AuditManifiestoController {
    private final AuditManifiestoRepository repo;
    private final TransporteService service;
    public AuditManifiestoController(AuditManifiestoRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditManifiesto> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditManifiesto buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
