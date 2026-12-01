package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.Bodega;
import com.transportemanints.repository.comercial.BodegaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/bodegas")
public class BodegaController {
    private final BodegaRepository repo;
    private final TransporteService service;
    public BodegaController(BodegaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Bodega> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Bodega buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Bodega> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Bodega row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Bodega actualizar(@PathVariable("id") Integer id, @RequestBody Bodega row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
