package com.transportemanints.controller.finanzas;

import com.transportemanints.model.finanzas.LiquidacionTractocamion;
import com.transportemanints.repository.finanzas.LiquidacionTractocamionRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/liquidaciones-tractocamion")
public class LiquidacionTractocamionController {
    private final LiquidacionTractocamionRepository repo;
    private final TransporteService service;
    public LiquidacionTractocamionController(LiquidacionTractocamionRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<LiquidacionTractocamion> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public LiquidacionTractocamion buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<LiquidacionTractocamion> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody LiquidacionTractocamion row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public LiquidacionTractocamion actualizar(@PathVariable("id") Integer id, @RequestBody LiquidacionTractocamion row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
