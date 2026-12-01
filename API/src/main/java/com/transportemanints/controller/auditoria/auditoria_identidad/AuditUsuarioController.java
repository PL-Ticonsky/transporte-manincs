package com.transportemanints.controller.auditoria.auditoria_identidad;

import com.transportemanints.model.auditoria.auditoria_identidad.AuditUsuario;
import com.transportemanints.repository.auditoria.auditoria_identidad.AuditUsuarioRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/usuario")
public class AuditUsuarioController {
    private final AuditUsuarioRepository repo;
    private final TransporteService service;
    public AuditUsuarioController(AuditUsuarioRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditUsuario> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditUsuario buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
