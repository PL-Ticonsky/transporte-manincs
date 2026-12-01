package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditAdmin;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditAdminRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/admin")
public class AuditAdminController {
    private final AuditAdminRepository repo;
    private final TransporteService service;
    public AuditAdminController(AuditAdminRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditAdmin> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditAdmin buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
