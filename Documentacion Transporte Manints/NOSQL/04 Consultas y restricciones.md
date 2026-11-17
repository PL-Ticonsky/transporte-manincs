# Consultas y restricciones

## Conexión e inspección

En Neo4j Desktop se abre Query y se selecciona la conexión de transporte en `bolt://localhost:7688`, base `neo4j`. Las siguientes consultas se ejecutan por separado.

```cypher
MATCH (p:PuntoVial)
RETURN count(p) AS total_nodos;
```

```cypher
MATCH ()-[r:TRAMO]->()
RETURN count(r) AS total_tramos;
```

Los registros de la carga dan 9.101.814 nodos y 18.338.436 relaciones. Para inspeccionar la estructura y ver una muestra en Graph se devuelven los nodos y las relaciones directamente.

```cypher
MATCH (a:PuntoVial)-[r:TRAMO]->(b:PuntoVial)
RETURN a, r, b
LIMIT 25;
```

```cypher
SHOW INDEXES YIELD name, state
RETURN name, state;
```

## Selección de los extremos

Se eligieron coordenadas aproximadas para Bogotá y Medellín. Esta consulta busca el punto más cercano dentro de una ventana de ±0,02 grados. La sintaxis `CALL (referencia)` fue ejecutada en el entorno mostrado en el chat.

```cypher
UNWIND [
  {ciudad: 'Bogotá', lat: 4.7110, lon: -74.0721},
  {ciudad: 'Medellín', lat: 6.2476, lon: -75.5658}
] AS referencia
CALL (referencia) {
  MATCH (p:PuntoVial)
  WHERE p.lat >= referencia.lat - 0.02
    AND p.lat <= referencia.lat + 0.02
    AND p.lon >= referencia.lon - 0.02
    AND p.lon <= referencia.lon + 0.02
  WITH p, point.distance(
    point({latitude: p.lat, longitude: p.lon}),
    point({latitude: referencia.lat, longitude: referencia.lon})
  ) AS distancia_m
  ORDER BY distancia_m, p.osm_id
  LIMIT 1
  RETURN p.osm_id AS osm_id, distancia_m
}
RETURN referencia.ciudad AS ciudad, osm_id, distancia_m;
```

| Ciudad de referencia | `osm_id` encontrado | Distancia aproximada a la referencia |
|---|---:|---:|
| Bogotá | 5401630370 | 12,366 m |
| Medellín | 358010309 | 10,994 m |

Estos puntos corresponden a las referencias utilizadas en la prueba. Para una operación real se elegirían las coordenadas de carga y descarga y se comprobaría su acceso a la red.

## Ruta Bogotá–Medellín

```cypher
MATCH (bogota:PuntoVial {osm_id: 5401630370})
MATCH (medellin:PuntoVial {osm_id: 358010309})
MATCH ruta = shortestPath((bogota)-[:TRAMO*]->(medellin))
RETURN ruta,
       length(ruta) AS tramos,
       round(reduce(metros = 0.0, tramo IN relationships(ruta) |
         metros + tramo.distance_m
       ) / 1000.0, 2) AS distancia_km;
```

La consulta devuelve un camino dirigido con el menor número de tramos. La captura de Desktop confirma un registro devuelto y la representación del camino en Graph. El archivo de coordenadas recibido contiene 8.064 puntos, equivalentes a 8.063 relaciones recorridas. Los kilómetros se calculan al ejecutar la consulta. Las fuentes revisadas carecen de un valor numérico conservado de esa distancia.

El aviso `03N91: Unbounded variable length pattern` aparece porque `[:TRAMO*]` carece de un máximo de saltos. El modelo incluye puntos muy cercanos entre sí, por lo que un límite como 15 saltos puede impedir alcanzar otra ciudad. Las búsquedas extensas pueden requerir recursos considerables.

## Restricción de 30 toneladas

Se ensayó una regla estricta que exigía `maxweight` presente y de al menos 30 en cada relación. La captura conservada muestra cero registros. La cobertura de los límites de peso sobre la red sigue pendiente de medir. La ausencia del dato excluye un tramo bajo esa regla.

Después se propuso una regla exploratoria que admite propiedades ausentes o vacías y aplica el límite a los valores numéricos reconocidos. Esta consulta interpreta valores como `30`, `30.0` y `30 t` en toneladas. Otros formatos quedan excluidos.

```cypher
MATCH (bogota:PuntoVial {osm_id: 5401630370})
MATCH (medellin:PuntoVial {osm_id: 358010309})
MATCH ruta = shortestPath((bogota)-[:TRAMO*]->(medellin))
WHERE all(tramo IN relationships(ruta) WHERE
  tramo.maxweight IS NULL
  OR trim(tramo.maxweight) = ''
  OR (
    toLower(trim(tramo.maxweight)) =~ '^[0-9]+([.][0-9]+)?( *t)?$'
    AND toFloat(trim(replace(toLower(trim(tramo.maxweight)), 't', ''))) >= 30
  )
)
RETURN ruta,
       length(ruta) AS tramos,
       size([tramo IN relationships(ruta)
             WHERE tramo.maxweight IS NULL OR trim(tramo.maxweight) = ''])
         AS tramos_sin_dato_de_peso,
       round(reduce(metros = 0.0, tramo IN relationships(ruta) |
         metros + tramo.distance_m
       ) / 1000.0, 2) AS distancia_km;
```

La regla admite incertidumbre en los segmentos sin dato de peso. El resultado se interpreta como ruta candidata según los límites registrados. `tramos_sin_dato_de_peso` cuantifica la parte pendiente de verificar. Para el ejemplo, el umbral representa el peso total del vehículo cargado. Si se conoce únicamente el peso de la mercancía, hace falta incorporar la masa del vehículo al parámetro de comparación.

Para repetir la regla estricta, se eliminan las dos alternativas que admiten `NULL` y texto vacío del predicado `all()`. El resultado de la variante permisiva todavía requiere verificación en la instancia. La consulta evalúa `maxweight`; las etiquetas de acceso, carga por eje, altura y horarios requieren sus propias reglas.

## Cobertura y diagnóstico del peso

Esta consulta cuenta las relaciones con límites presentes. Las dos direcciones de una vía aportan relaciones separadas al conteo.

```cypher
MATCH ()-[r:TRAMO]->()
RETURN count(*) AS total_tramos,
       sum(CASE WHEN r.maxweight IS NULL OR trim(r.maxweight) = ''
                THEN 1 ELSE 0 END) AS sin_dato_de_peso,
       sum(CASE WHEN r.maxweight IS NOT NULL AND trim(r.maxweight) <> ''
                THEN 1 ELSE 0 END) AS con_dato_de_peso;
```

Para revisar los formatos existentes se agrupan los valores originales.

```cypher
MATCH ()-[r:TRAMO]->()
WHERE r.maxweight IS NOT NULL AND trim(r.maxweight) <> ''
RETURN r.maxweight AS valor_original, count(*) AS tramos
ORDER BY tramos DESC
LIMIT 30;
```

Estas dos consultas documentan cómo investigar la cobertura. Sus resultados numéricos quedan pendientes de ejecución.

## Consultas descartadas y errores encontrados

La consulta inicial usaba `Municipio`, `CARRETERA`, `nombre`, `peso_maximo_ton` y `distancia_km`. El esquema importado utiliza `PuntoVial`, `TRAMO`, `osm_id`, `maxweight` y `distance_m`. Buscar ciudades con las primeras etiquetas impedía identificar los extremos.

También se propuso Dijkstra mediante Neo4j Graph Data Science. La instancia devolvió `42N08` con el mensaje de que `gds.shortestPath.dijkstra.stream()` no estaba disponible. Se continuó con `shortestPath()` por decisión del usuario. La búsqueda ponderada por metros queda pendiente de implementación.

## Visualización parcial en Graph

Para inspeccionar una parte del camino se pueden devolver sus primeras 50 relaciones con sus extremos.

```cypher
MATCH (bogota:PuntoVial {osm_id: 5401630370})
MATCH (medellin:PuntoVial {osm_id: 358010309})
MATCH ruta = shortestPath((bogota)-[:TRAMO*]->(medellin))
UNWIND relationships(ruta)[0..50] AS tramo
RETURN startNode(tramo) AS origen, tramo, endNode(tramo) AS destino;
```

El recorte se aplica a la salida después de calcular la ruta. Para inspeccionar una ruta filtrada, se conserva el `WHERE all(...)` de peso inmediatamente después de su `MATCH` y antes de `UNWIND`. La representación geográfica completa se documenta en [[05 Visualizacion en mapa]].
