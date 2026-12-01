package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditSudo;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditSudoRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/sudo")
public class AuditSudoController {
    private final AuditSudoRepository repo;
    private final TransporteService service;
    public AuditSudoController(AuditSudoRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditSudo> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditSudo buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
