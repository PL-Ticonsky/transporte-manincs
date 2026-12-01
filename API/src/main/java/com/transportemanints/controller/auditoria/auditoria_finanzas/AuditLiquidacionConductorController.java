package com.transportemanints.controller.auditoria.auditoria_finanzas;

import com.transportemanints.model.auditoria.auditoria_finanzas.AuditLiquidacionConductor;
import com.transportemanints.repository.auditoria.auditoria_finanzas.AuditLiquidacionConductorRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/liquidacion-conductor")
public class AuditLiquidacionConductorController {
    private final AuditLiquidacionConductorRepository repo;
    private final TransporteService service;
    public AuditLiquidacionConductorController(AuditLiquidacionConductorRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditLiquidacionConductor> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditLiquidacionConductor buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
