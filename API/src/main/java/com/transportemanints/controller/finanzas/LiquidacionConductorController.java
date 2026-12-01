package com.transportemanints.controller.finanzas;

import com.transportemanints.model.finanzas.LiquidacionConductor;
import com.transportemanints.repository.finanzas.LiquidacionConductorRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/liquidaciones-conductor")
public class LiquidacionConductorController {
    private final LiquidacionConductorRepository repo;
    private final TransporteService service;
    public LiquidacionConductorController(LiquidacionConductorRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<LiquidacionConductor> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public LiquidacionConductor buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<LiquidacionConductor> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody LiquidacionConductor row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public LiquidacionConductor actualizar(@PathVariable("id") Integer id, @RequestBody LiquidacionConductor row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
