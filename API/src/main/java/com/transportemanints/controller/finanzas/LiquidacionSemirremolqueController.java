package com.transportemanints.controller.finanzas;

import com.transportemanints.model.finanzas.LiquidacionSemirremolque;
import com.transportemanints.repository.finanzas.LiquidacionSemirremolqueRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/liquidaciones-semirremolque")
public class LiquidacionSemirremolqueController {
    private final LiquidacionSemirremolqueRepository repo;
    private final TransporteService service;
    public LiquidacionSemirremolqueController(LiquidacionSemirremolqueRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<LiquidacionSemirremolque> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public LiquidacionSemirremolque buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<LiquidacionSemirremolque> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody LiquidacionSemirremolque row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public LiquidacionSemirremolque actualizar(@PathVariable("id") Integer id, @RequestBody LiquidacionSemirremolque row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
