package com.transportemanints.controller.flota;

import com.transportemanints.model.flota.Semirremolque;
import com.transportemanints.repository.flota.SemirremolqueRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/semirremolques")
public class SemirremolqueController {
    private final SemirremolqueRepository repo;
    private final TransporteService service;
    public SemirremolqueController(SemirremolqueRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Semirremolque> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Semirremolque buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Semirremolque> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Semirremolque row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Semirremolque actualizar(@PathVariable("id") String id, @RequestBody Semirremolque row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
