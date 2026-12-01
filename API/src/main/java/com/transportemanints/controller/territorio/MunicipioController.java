package com.transportemanints.controller.territorio;

import com.transportemanints.model.territorio.Municipio;
import com.transportemanints.repository.territorio.MunicipioRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.List;

@RestController
@RequestMapping("/municipios")
public class MunicipioController {
    private final MunicipioRepository repo;
    private final TransporteService service;
    public MunicipioController(MunicipioRepository repo, TransporteService service) {
        this.repo = repo;
        this.service = service;
    }

    @GetMapping
    public List<Municipio> listar(@RequestParam(name="limite",defaultValue="100") int limite,
                              @RequestParam(name="desplazamiento",defaultValue="0") int desplazamiento) {
        return repo.findAll(limite, desplazamiento);
    }

    @GetMapping("/{id}")
    public Municipio buscar(@PathVariable("id") Integer id) {
        return service.buscar(repo, id);
    }

    @PostMapping
    public ResponseEntity<Municipio> crear(@RequestHeader(value="Idempotency-Key",required=false) java.util.UUID clave, @RequestBody Municipio row) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.crear(repo, row, clave));
    }

    @PutMapping("/{id}")
    public Municipio actualizar(@PathVariable("id") Integer id, @RequestBody Municipio row) {
        return service.actualizar(repo, row, id);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable("id") Integer id) {
        service.eliminar(repo, id);
        return ResponseEntity.noContent().build();
    }
}
