package com.transportemanints.controller.identidad;

import com.transportemanints.model.identidad.Gerente;
import com.transportemanints.repository.identidad.GerenteRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/gerentes")
public class GerenteController {
    private final GerenteRepository repo;
    private final TransporteService service;
    public GerenteController(GerenteRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Gerente> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Gerente buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Gerente> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Gerente row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Gerente actualizar(@PathVariable("id") String id, @RequestBody Gerente row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
