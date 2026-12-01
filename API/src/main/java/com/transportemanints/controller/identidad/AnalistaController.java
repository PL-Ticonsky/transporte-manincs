package com.transportemanints.controller.identidad;

import com.transportemanints.model.identidad.Analista;
import com.transportemanints.repository.identidad.AnalistaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/analistas")
public class AnalistaController {
    private final AnalistaRepository repo;
    private final TransporteService service;
    public AnalistaController(AnalistaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Analista> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Analista buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Analista> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Analista row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Analista actualizar(@PathVariable("id") String id, @RequestBody Analista row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
