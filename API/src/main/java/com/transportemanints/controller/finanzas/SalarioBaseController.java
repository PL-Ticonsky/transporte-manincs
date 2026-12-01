package com.transportemanints.controller.finanzas;

import com.transportemanints.model.finanzas.SalarioBase;
import com.transportemanints.repository.finanzas.SalarioBaseRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/salarios-base")
public class SalarioBaseController {
    private final SalarioBaseRepository repo;
    private final TransporteService service;
    public SalarioBaseController(SalarioBaseRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<SalarioBase> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public SalarioBase buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<SalarioBase> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody SalarioBase row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public SalarioBase actualizar(@PathVariable("id") Integer id, @RequestBody SalarioBase row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
