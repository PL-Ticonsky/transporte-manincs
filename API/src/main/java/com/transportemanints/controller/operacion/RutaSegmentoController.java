package com.transportemanints.controller.operacion;

import com.transportemanints.model.operacion.RutaSegmento;
import com.transportemanints.repository.operacion.RutaSegmentoRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/segmentos-ruta")
public class RutaSegmentoController {
    private final RutaSegmentoRepository repo;
    private final TransporteService service;
    public RutaSegmentoController(RutaSegmentoRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<RutaSegmento> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id_ruta}/{orden_segmento}")
    public RutaSegmento buscar(@PathVariable("id_ruta") Integer id_ruta, @PathVariable("orden_segmento") Integer orden_segmento) {
        return service.buscar(repo, id_ruta, orden_segmento);
    }

    @PostMapping
    public ResponseEntity<RutaSegmento> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody RutaSegmento row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id_ruta}/{orden_segmento}")
    public RutaSegmento actualizar(@PathVariable("id_ruta") Integer id_ruta, @PathVariable("orden_segmento") Integer orden_segmento, @RequestBody RutaSegmento row) {
        return service.actualizar(repo, row, id_ruta, orden_segmento);
    }

    @DeleteMapping("/{id_ruta}/{orden_segmento}")
    public ResponseEntity<Void> eliminar(@PathVariable("id_ruta") Integer id_ruta, @PathVariable("orden_segmento") Integer orden_segmento) {
        service.eliminar(repo, id_ruta, orden_segmento);
        return ResponseEntity.noContent().build();
    }
}
