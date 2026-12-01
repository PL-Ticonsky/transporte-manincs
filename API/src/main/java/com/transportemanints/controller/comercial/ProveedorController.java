package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.Proveedor;
import com.transportemanints.repository.comercial.ProveedorRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/proveedores")
public class ProveedorController {
    private final ProveedorRepository repo;
    private final TransporteService service;
    public ProveedorController(ProveedorRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Proveedor> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Proveedor buscar(@PathVariable("id") String id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Proveedor> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Proveedor row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Proveedor actualizar(@PathVariable("id") String id, @RequestBody Proveedor row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") String id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
