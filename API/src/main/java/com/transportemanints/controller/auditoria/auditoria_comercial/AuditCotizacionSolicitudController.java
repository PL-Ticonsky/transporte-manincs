package com.transportemanints.controller.auditoria.auditoria_comercial;

import com.transportemanints.model.auditoria.auditoria_comercial.AuditCotizacionSolicitud;
import com.transportemanints.repository.auditoria.auditoria_comercial.AuditCotizacionSolicitudRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/auditorias/cotizacion-solicitud")
public class AuditCotizacionSolicitudController {
    private final AuditCotizacionSolicitudRepository repo;
    private final TransporteService service;
    public AuditCotizacionSolicitudController(AuditCotizacionSolicitudRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<AuditCotizacionSolicitud> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public AuditCotizacionSolicitud buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }
}
