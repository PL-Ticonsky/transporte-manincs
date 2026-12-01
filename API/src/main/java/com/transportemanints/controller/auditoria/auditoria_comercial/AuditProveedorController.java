package com.transportemanints.controller.auditoria.auditoria_comercial;

import com.transportemanints.model.auditoria.auditoria_comercial.AuditProveedor;
import com.transportemanints.repository.auditoria.auditoria_comercial.AuditProveedorRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/proveedor")
public class AuditProveedorController {
    private final AuditProveedorRepository repo;
    private final TransporteService service;
    public AuditProveedorController(AuditProveedorRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditProveedor> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditProveedor buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
