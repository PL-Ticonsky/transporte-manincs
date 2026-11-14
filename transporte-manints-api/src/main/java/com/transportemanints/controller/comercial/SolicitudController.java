package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.RegistroSolicitudCotizacion;
import com.transportemanints.model.comercial.Solicitud;
import com.transportemanints.model.comercial.SolicitudCotizacionCreada;
import com.transportemanints.repository.comercial.SolicitudRepository;
import com.transportemanints.service.SolicitudCotizacionService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/solicitudes")
public class SolicitudController {

    private final SolicitudRepository solicitudes;
    private final SolicitudCotizacionService servicio;

    public SolicitudController(SolicitudRepository solicitudes, SolicitudCotizacionService servicio) {
        this.solicitudes = solicitudes;
        this.servicio = servicio;
    }

    @GetMapping
    public List<Solicitud> listar() {
        return solicitudes.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Solicitud> buscar(@PathVariable("id") int id) {
        return solicitudes.findById(id).map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Solicitud> crear(@RequestBody Solicitud solicitud) {
        return ResponseEntity.status(HttpStatus.CREATED).body(solicitudes.save(solicitud));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Void> actualizar(@PathVariable("id") int id,
                                           @RequestBody Solicitud solicitud) {
        return solicitudes.update(id, solicitud)
                ? ResponseEntity.ok().build()
                : ResponseEntity.notFound().build();
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") int id) {
        return solicitudes.delete(id)
                ? ResponseEntity.noContent().build()
                : ResponseEntity.notFound().build();
    }

    @PostMapping("/con-cotizacion")
    public ResponseEntity<SolicitudCotizacionCreada> registrarConCotizacion(
            @RequestBody RegistroSolicitudCotizacion request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(servicio.registrar(request));
    }
}
