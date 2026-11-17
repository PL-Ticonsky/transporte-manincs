package com.transportemanints.controller.comercial;

import com.transportemanints.model.comercial.TipoCarga;
import com.transportemanints.repository.comercial.TipoCargaRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/tipos-carga")
public class TipoCargaController {

    private final TipoCargaRepository tipos;

    public TipoCargaController(TipoCargaRepository tipos) {
        this.tipos = tipos;
    }

    @GetMapping
    public List<TipoCarga> listar() {
        return tipos.findAll();
    }

    @PostMapping
    public ResponseEntity<TipoCarga> crear(@RequestBody TipoCarga tipo) {
        return ResponseEntity.status(HttpStatus.CREATED).body(tipos.save(tipo));
    }
}
