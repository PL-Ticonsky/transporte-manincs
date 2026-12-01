package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.PagoProveedor;
import com.transportemanints.repository.comercial.PagoProveedorRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/pagos-proveedor")
public class PagoProveedorController {
    private final PagoProveedorRepository repo;
    private final TransporteService service;
    public PagoProveedorController(PagoProveedorRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<PagoProveedor> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public PagoProveedor buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<PagoProveedor> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody PagoProveedor row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public PagoProveedor actualizar(@PathVariable("id") Integer id, @RequestBody PagoProveedor row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
