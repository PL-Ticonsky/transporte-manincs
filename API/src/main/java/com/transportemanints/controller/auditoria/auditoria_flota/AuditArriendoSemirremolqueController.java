package com.transportemanints.controller.auditoria.auditoria_flota;

import com.transportemanints.model.auditoria.auditoria_flota.AuditArriendoSemirremolque;
import com.transportemanints.repository.auditoria.auditoria_flota.AuditArriendoSemirremolqueRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/arriendo-semirremolque")
public class AuditArriendoSemirremolqueController {
    private final AuditArriendoSemirremolqueRepository repo;
    private final TransporteService service;
    public AuditArriendoSemirremolqueController(AuditArriendoSemirremolqueRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditArriendoSemirremolque> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditArriendoSemirremolque buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
