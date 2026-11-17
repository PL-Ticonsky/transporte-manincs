# Modelo del grafo

## Vértices

Cada vértice tiene la etiqueta `PuntoVial` y representa un punto OSM con coordenadas. La carga conserva todos los puntos válidos del archivo final, incluidos los que describen la geometría de las vías entre intersecciones.

| Propiedad | Tipo | Significado |
|---|---|---|
| `osm_id` | Entero | Identificador original del nodo OSM |
| `lat` | Decimal de doble precisión | Latitud |
| `lon` | Decimal de doble precisión | Longitud |

La restricción `punto_osm_unico` exige un `osm_id` único para cada `PuntoVial`.

```cypher
CREATE CONSTRAINT punto_osm_unico IF NOT EXISTS
FOR (p:PuntoVial) REQUIRE p.osm_id IS UNIQUE;
```

Un municipio se localiza eligiendo un punto de la red cercano a las coordenadas de interés. Los nombres de ciudad utilizados en las consultas sirven como referencia externa para seleccionar esos puntos.

## Aristas

Cada arista es una relación dirigida `TRAMO` entre puntos consecutivos de una vía OSM. Una calle de doble sentido produce dos relaciones para cada pareja. El modelo conserva el detalle geométrico de la red.

```text
(a:PuntoVial)-[r:TRAMO]->(b:PuntoVial)
```

| Propiedad | Tipo | Significado |
|---|---|---|
| `osm_way_id` | Entero largo | Identificador de la vía OSM de origen |
| `segment_index` | Entero | Posición de la pareja dentro de la vía, empezando en cero |
| `distance_m` | Decimal de doble precisión | Distancia Haversine entre los dos extremos, en metros |
| `highway` | Texto | Clase de vía |
| `name` | Texto | Nombre de la vía |
| `ref` | Texto | Referencia o código de la vía |
| `maxspeed` | Texto | Límite de velocidad registrado |
| `maxweight` | Texto | Límite de peso registrado |
| `maxheight` | Texto | Límite de altura registrado |
| `maxwidth` | Texto | Límite de ancho registrado |
| `maxlength` | Texto | Límite de longitud registrado |
| `maxaxleload` | Texto | Límite de carga por eje registrado |
| `hgv` | Texto | Etiqueta de acceso para vehículos pesados |
| `access` | Texto | Etiqueta general de acceso |
| `motor_vehicle` | Texto | Etiqueta de acceso para vehículos de motor |
| `surface` | Texto | Superficie de la vía |
| `oneway` | Texto | Valor original de sentido de circulación |
| `junction` | Texto | Tipo de unión, por ejemplo rotonda |
| `access_conditional` | Texto | Valor original de `access:conditional` |
| `motor_vehicle_conditional` | Texto | Valor original de `motor_vehicle:conditional` |
| `hgv_conditional` | Texto | Valor original de `hgv:conditional` |

Las etiquetas dependen de lo que esté presente en cada vía. El conversor escribe un campo vacío para etiquetas ausentes. Las consultas contemplan propiedades ausentes y texto vacío. Los límites físicos permanecen como texto con sus unidades originales. [Definición de los CSV y exportación](../../NOSQL/scripts/osm_a_neo4j.py).

## Conectividad

Una vía OSM contiene una secuencia ordenada de referencias a nodos. Por ejemplo, una vía con puntos `10, 20, 30` aporta las parejas `10–20` y `20–30`. Otra vía con puntos `30, 40` se conecta mediante el vértice compartido `30`.

Las vías se identifican mediante `osm_way_id` en sus relaciones. Dos puntos con iguales coordenadas y diferentes identificadores mantienen identidades distintas. La conexión depende de compartir el nodo OSM. El sentido de cada arista determina qué recorridos dirigidos puede seguir la búsqueda.

Las relaciones OSM del PBF son objetos del formato fuente. Las 18.338.436 relaciones `TRAMO` de Neo4j se generan al dividir las vías. Por eso el PBF final puede tener cero relaciones OSM y producir millones de aristas en el grafo.

## Alcance actual

El grafo permite estudiar conectividad, buscar caminos y sumar las distancias de sus segmentos. La implementación actual deja pendientes las restricciones de giro, horarios, barreras y la interpretación completa de acceso y límites físicos. Los atributos de los nodos OSM, aparte de su ID y coordenadas, quedan fuera de la exportación. Los sentidos reversibles y alternados se representan provisionalmente en ambos sentidos.

`shortestPath()` optimiza el número de aristas. Una ruta con menos aristas puede tener más kilómetros que otra. La distancia total se obtiene sumando `distance_m` después de elegir el camino.

La base vial es independiente de PostgreSQL. Los identificadores sintéticos `TEST-*` de las tablas relacionales permanecen pendientes de adaptación al modelo OSM. La API de enrutamiento y esa integración corresponden a etapas posteriores. [Alcance registrado de la carga](../../NOSQL/README.md).
