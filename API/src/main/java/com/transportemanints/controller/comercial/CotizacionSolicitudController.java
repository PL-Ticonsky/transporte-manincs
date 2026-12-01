package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.CotizacionSolicitud;
import com.transportemanints.repository.comercial.CotizacionSolicitudRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/cotizaciones")
public class CotizacionSolicitudController {
    private final CotizacionSolicitudRepository repo;
    private final TransporteService service;
    public CotizacionSolicitudController(CotizacionSolicitudRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<CotizacionSolicitud> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public CotizacionSolicitud buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<CotizacionSolicitud> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody CotizacionSolicitud row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public CotizacionSolicitud actualizar(@PathVariable("id") Integer id, @RequestBody CotizacionSolicitud row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
