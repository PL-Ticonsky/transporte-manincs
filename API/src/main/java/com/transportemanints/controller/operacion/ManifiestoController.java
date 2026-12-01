package com.transportemanints.controller.operacion;

import com.transportemanints.model.operacion.Manifiesto;
import com.transportemanints.repository.operacion.ManifiestoRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/manifiestos")
public class ManifiestoController {
    private final ManifiestoRepository repo;
    private final TransporteService service;
    public ManifiestoController(ManifiestoRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Manifiesto> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Manifiesto buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Manifiesto> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Manifiesto row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Manifiesto actualizar(@PathVariable("id") Integer id, @RequestBody Manifiesto row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
