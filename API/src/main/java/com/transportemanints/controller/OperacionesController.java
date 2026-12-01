package com.transportemanints.controller;
import com.transportemanints.model.comercial.*;
import com.transportemanints.repository.ProcedimientosRepository;
import com.transportemanints.service.TransporteService;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.*;
import java.util.*;

@RestController
public class OperacionesController {
 private final TransporteService service;
 private final ProcedimientosRepository repo;
 public OperacionesController(TransporteService service,ProcedimientosRepository repo) { this.service=service;this.repo=repo; }
 public record Confirmacion(Integer idCotizacion,String nitProveedor) {}
 @GetMapping("/api/operaciones") public List<Map<String,Object>> operaciones() { return repo.operaciones(); }
 @PostMapping("/operaciones/solicitudes") public ResponseEntity<Object> solicitud(@RequestBody Solicitud value,@RequestHeader(value="Idempotency-Key",required=false) UUID key) {
  return ResponseEntity.status(201).body(service.registrarSolicitud(value,key));
 }
 @PostMapping("/operaciones/cotizaciones") public ResponseEntity<Object> cotizacion(@RequestBody CotizacionSolicitud value,@RequestHeader(value="Idempotency-Key",required=false) UUID key) {
  return ResponseEntity.status(201).body(service.crearCotizacion(value,key));
 }
 @PostMapping("/operaciones/confirmar-pago") public Object pago(@RequestBody Confirmacion value,@RequestHeader(value="Idempotency-Key",required=false) UUID key) {
  return service.confirmarPago(value.idCotizacion(),value.nitProveedor(),key);
 }
 @GetMapping("/reportes/rutas") public List<Map<String,Object>> rutas(@RequestParam(defaultValue="100") int limite) { validar(limite);return repo.rutas(limite); }
 @GetMapping("/reportes/disponibilidad") public List<Map<String,Object>> disponibilidad(@RequestParam(defaultValue="100") int limite) { validar(limite);return repo.disponibilidad(limite); }
 private void validar(int limite) { if(limite<1||limite>500)throw new IllegalArgumentException("Límite inválido"); }
}
