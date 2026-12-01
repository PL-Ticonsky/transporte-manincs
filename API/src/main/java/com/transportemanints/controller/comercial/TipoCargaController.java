package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.TipoCarga;
import com.transportemanints.repository.comercial.TipoCargaRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/tipos-carga")
public class TipoCargaController {
    private final TipoCargaRepository repo;
    private final TransporteService service;
    public TipoCargaController(TipoCargaRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<TipoCarga> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public TipoCarga buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<TipoCarga> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody TipoCarga row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public TipoCarga actualizar(@PathVariable("id") Integer id, @RequestBody TipoCarga row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
