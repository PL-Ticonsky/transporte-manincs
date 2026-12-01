package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.Solicitud;
import com.transportemanints.repository.comercial.SolicitudRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/solicitudes")
public class SolicitudController {
    private final SolicitudRepository repo;
    private final TransporteService service;
    public SolicitudController(SolicitudRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Solicitud> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Solicitud buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Solicitud> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Solicitud row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Solicitud actualizar(@PathVariable("id") Integer id, @RequestBody Solicitud row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/con-cotizacion")
    public ResponseEntity<com.transportemanints.model.comercial.SolicitudCotizacionCreada> conjunta(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave,
            @RequestBody com.transportemanints.model.comercial.RegistroSolicitudCotizacion request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.registrarConCotizacion(request, clave));
    }
}
