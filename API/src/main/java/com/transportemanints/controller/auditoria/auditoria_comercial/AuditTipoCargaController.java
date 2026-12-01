package com.transportemanints.controller.auditoria.auditoria_comercial;

import com.transportemanints.model.auditoria.auditoria_comercial.AuditTipoCarga;
import com.transportemanints.repository.auditoria.auditoria_comercial.AuditTipoCargaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/tipo-carga")
public class AuditTipoCargaController {
    private final AuditTipoCargaRepository repo;
    private final TransporteService service;
    public AuditTipoCargaController(AuditTipoCargaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditTipoCarga> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditTipoCarga buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
