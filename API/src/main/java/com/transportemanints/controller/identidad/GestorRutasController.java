package com.transportemanints.controller.identidad;

import com.transportemanints.model.identidad.GestorRutas;
import com.transportemanints.repository.identidad.GestorRutasRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/gestores-rutas")
public class GestorRutasController {
    private final GestorRutasRepository repo;
    private final TransporteService service;
    public GestorRutasController(GestorRutasRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<GestorRutas> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public GestorRutas buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<GestorRutas> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody GestorRutas row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public GestorRutas actualizar(@PathVariable("id") String id, @RequestBody GestorRutas row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
