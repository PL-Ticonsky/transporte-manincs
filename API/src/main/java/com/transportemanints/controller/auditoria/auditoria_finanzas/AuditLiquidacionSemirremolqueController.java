package com.transportemanints.controller.auditoria.auditoria_finanzas;

import com.transportemanints.model.auditoria.auditoria_finanzas.AuditLiquidacionSemirremolque;
import com.transportemanints.repository.auditoria.auditoria_finanzas.AuditLiquidacionSemirremolqueRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/liquidacion-semirremolque")
public class AuditLiquidacionSemirremolqueController {
    private final AuditLiquidacionSemirremolqueRepository repo;
    private final TransporteService service;
    public AuditLiquidacionSemirremolqueController(AuditLiquidacionSemirremolqueRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditLiquidacionSemirremolque> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditLiquidacionSemirremolque buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
