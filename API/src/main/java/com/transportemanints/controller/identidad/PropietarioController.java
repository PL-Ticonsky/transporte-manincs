package com.transportemanints.controller.identidad;

import com.transportemanints.model.identidad.Propietario;
import com.transportemanints.repository.identidad.PropietarioRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/propietarios")
public class PropietarioController {
    private final PropietarioRepository repo;
    private final TransporteService service;
    public PropietarioController(PropietarioRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Propietario> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Propietario buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Propietario> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Propietario row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Propietario actualizar(@PathVariable("id") String id, @RequestBody Propietario row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
