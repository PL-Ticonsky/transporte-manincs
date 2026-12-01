package com.transportemanints.controller.auditoria.auditoria_flota;

import com.transportemanints.model.auditoria.auditoria_flota.AuditArriendoTractocamion;
import com.transportemanints.repository.auditoria.auditoria_flota.AuditArriendoTractocamionRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/arriendo-tractocamion")
public class AuditArriendoTractocamionController {
    private final AuditArriendoTractocamionRepository repo;
    private final TransporteService service;
    public AuditArriendoTractocamionController(AuditArriendoTractocamionRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditArriendoTractocamion> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditArriendoTractocamion buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
