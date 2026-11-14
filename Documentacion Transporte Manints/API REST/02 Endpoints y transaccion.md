# Endpoints y transacción

## Operaciones implementadas

| Método | Ruta | Resultado |
|---|---|---|
| GET | `/solicitudes` | 200 con la lista |
| GET | `/solicitudes/{id}` | 200 con el objeto; 404 si no existe |
| POST | `/solicitudes` | 201 con el objeto y su ID |
| PUT | `/solicitudes/{id}` | 200; 404 si no existe |
| DELETE | `/solicitudes/{id}` | 204; 404 si no existe |
| GET | `/tipos-carga` | 200 con la lista |
| POST | `/tipos-carga` | 201 con el objeto y su ID |
| POST | `/solicitudes/con-cotizacion` | 201 con ambos objetos; 400 por regla de entrada; 409 por restricción SQL |

## Alta conjunta

El cliente envía un objeto `solicitud` y otro `cotizacion`. El servicio valida las referencias obligatorias, el peso positivo, la cédula del analista, la tarifa y la distancia positivas. Guarda la solicitud, toma su `idSolicitud`, calcula `valorTotal = tarifaKgKm × distanciaEstimadaKm × pesoCargaKg` y guarda la cotización relacionada. El método del servicio está anotado con `@Transactional`; Spring confirma ambos INSERT al terminar o revierte ambos si el segundo falla. El controlador llama al servicio, no a dos repositorios por separado.

Ejemplo de cuerpo:

```json
{
  "solicitud": {
    "idBodegaOrigen": 1,
    "idMunicipioDestino": 1,
    "idTipoCarga": 1,
    "pesoCargaKg": 12.5,
    "descripcionMercancia": "Carga de prueba"
  },
  "cotizacion": {
    "cedulaAnalista": "1000000002",
    "tarifaKgKm": 2.5,
    "distanciaEstimadaKm": 10,
    "duracionEstimadaHoras": 1
  }
}
```

Los IDs y la cédula deben existir en la base que se use. El ejemplo pertenece a la población sintética de pruebas y no se debe asumir que coincide con todos los entornos.

## Errores y alcance

La prueba de rollback usa una cédula de analista inexistente. El INSERT de `solicitud` ya ocurrió cuando PostgreSQL rechaza el INSERT de `cotizacion_solicitud` por su FK. `ManejadorErrores` devuelve 409 y Spring revierte la solicitud. Las reglas verificadas antes de guardar devuelven 400. Otros controladores del proyecto todavía no tienen endpoints; esta implementación cubre el caso de uso elegido para los talleres.
