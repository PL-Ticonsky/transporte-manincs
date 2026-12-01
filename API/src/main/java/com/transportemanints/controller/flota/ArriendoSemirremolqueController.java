package com.transportemanints.controller.flota;

import com.transportemanints.model.flota.ArriendoSemirremolque;
import com.transportemanints.repository.flota.ArriendoSemirremolqueRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/arriendos-semirremolque")
public class ArriendoSemirremolqueController {
    private final ArriendoSemirremolqueRepository repo;
    private final TransporteService service;
    public ArriendoSemirremolqueController(ArriendoSemirremolqueRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<ArriendoSemirremolque> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public ArriendoSemirremolque buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<ArriendoSemirremolque> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody ArriendoSemirremolque row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public ArriendoSemirremolque actualizar(@PathVariable("id") Integer id, @RequestBody ArriendoSemirremolque row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
