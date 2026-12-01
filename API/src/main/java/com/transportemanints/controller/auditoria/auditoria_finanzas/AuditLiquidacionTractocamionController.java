package com.transportemanints.controller.auditoria.auditoria_finanzas;

import com.transportemanints.model.auditoria.auditoria_finanzas.AuditLiquidacionTractocamion;
import com.transportemanints.repository.auditoria.auditoria_finanzas.AuditLiquidacionTractocamionRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/liquidacion-tractocamion")
public class AuditLiquidacionTractocamionController {
    private final AuditLiquidacionTractocamionRepository repo;
    private final TransporteService service;
    public AuditLiquidacionTractocamionController(AuditLiquidacionTractocamionRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditLiquidacionTractocamion> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditLiquidacionTractocamion buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
