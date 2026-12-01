package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditTelefono;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditTelefonoRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/telefono")
public class AuditTelefonoController {
    private final AuditTelefonoRepository repo;
    private final TransporteService service;
    public AuditTelefonoController(AuditTelefonoRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditTelefono> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditTelefono buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
