package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditPropietario;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditPropietarioRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/propietario")
public class AuditPropietarioController {
    private final AuditPropietarioRepository repo;
    private final TransporteService service;
    public AuditPropietarioController(AuditPropietarioRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditPropietario> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditPropietario buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
