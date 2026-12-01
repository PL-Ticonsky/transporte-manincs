package com.transportemanints.controller.flota;

import com.transportemanints.model.flota.ArriendoTractocamion;
import com.transportemanints.repository.flota.ArriendoTractocamionRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/arriendos-tractocamion")
public class ArriendoTractocamionController {
    private final ArriendoTractocamionRepository repo;
    private final TransporteService service;
    public ArriendoTractocamionController(ArriendoTractocamionRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<ArriendoTractocamion> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public ArriendoTractocamion buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<ArriendoTractocamion> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody ArriendoTractocamion row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public ArriendoTractocamion actualizar(@PathVariable("id") Integer id, @RequestBody ArriendoTractocamion row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
