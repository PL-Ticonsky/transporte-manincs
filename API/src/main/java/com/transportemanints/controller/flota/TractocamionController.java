package com.transportemanints.controller.flota;

import com.transportemanints.model.flota.Tractocamion;
import com.transportemanints.repository.flota.TractocamionRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/tractocamiones")
public class TractocamionController {
    private final TractocamionRepository repo;
    private final TransporteService service;
    public TractocamionController(TractocamionRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Tractocamion> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Tractocamion buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Tractocamion> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Tractocamion row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Tractocamion actualizar(@PathVariable("id") String id, @RequestBody Tractocamion row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
