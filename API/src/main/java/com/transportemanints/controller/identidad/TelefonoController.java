package com.transportemanints.controller.identidad;

import com.transportemanints.model.identidad.Telefono;
import com.transportemanints.repository.identidad.TelefonoRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/telefonos")
public class TelefonoController {
    private final TelefonoRepository repo;
    private final TransporteService service;
    public TelefonoController(TelefonoRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Telefono> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Telefono buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Telefono> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Telefono row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Telefono actualizar(@PathVariable("id") String id, @RequestBody Telefono row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
