# Visualización de la ruta en mapa

## Salida de Neo4j

La pestaña Graph de Neo4j Desktop permite inspeccionar las conexiones. La disposición visual de los nodos utiliza un diseño de grafo. Para dibujar el trazado geográfico se exportan las coordenadas de los puntos en el orden del camino.

La siguiente consulta produce la geometría de la ruta inicial Bogotá–Medellín.

```cypher
MATCH (bogota:PuntoVial {osm_id: 5401630370})
MATCH (medellin:PuntoVial {osm_id: 358010309})
MATCH ruta = shortestPath((bogota)-[:TRAMO*]->(medellin))
RETURN {
  type: 'LineString',
  coordinates: [p IN nodes(ruta) | [p.lon, p.lat]]
} AS geojson;
```

Para exportar una ruta con restricción de peso se añade el mismo `WHERE all(...)` de [[04 Consultas y restricciones]] entre el `MATCH ruta` y el `RETURN`. La exportación conserva el camino elegido por esa búsqueda. Una exportación de la consulta inicial contiene la ruta sin ese filtro.

GeoJSON utiliza el orden **longitud, latitud**. Conservar el orden de `nodes(ruta)` permite reconstruir cada segmento entre puntos consecutivos.

## Diferencia de formato al copiar

El resultado de Cypher es un mapa. En el texto recibido del usuario, Neo4j lo representó con claves sin comillas.

```text
{
  coordinates: [[-74.0721199, 4.7108907], [-74.0720086, 4.7109011]],
  type: "LineString"
}
```

Para obtener JSON válido se entrecomillan las claves. Este ejemplo de dos puntos muestra el formato esperado.

```json
{
  "type": "LineString",
  "coordinates": [
    [-74.0721199, 4.7108907],
    [-74.0720086, 4.7109011]
  ]
}
```

En la pestaña Raw se copia únicamente el objeto de la columna `geojson`. Si la salida incluye envolturas de filas o el nombre de la columna, primero se extrae la geometría. Las coordenadas de la ruta deben quedar completas.

## Conversión reproducible a archivo

Se guarda la geometría copiada como `ruta_neo4j.txt`. El siguiente ejemplo se ejecuta con Python 3 desde esa misma carpeta, usando Bash. Convierte el formato concreto recibido, valida las coordenadas y genera `ruta.geojson` con una `FeatureCollection` que contiene una sola ruta.

```bash
python - <<'PY'
import json
import re
from pathlib import Path

entrada = Path('ruta_neo4j.txt')
texto = entrada.read_text(encoding='utf-8')
texto = re.sub(
    r'([,{]\s*)(coordinates|type)(\s*:)',
    r'\1"\2"\3',
    texto,
)
geometria = json.loads(texto)

if geometria.get('type') != 'LineString':
    raise ValueError('Se esperaba una geometría LineString')

coordenadas = geometria.get('coordinates')
if not isinstance(coordenadas, list) or len(coordenadas) < 2:
    raise ValueError('Se requieren al menos dos puntos')

for punto in coordenadas:
    if not isinstance(punto, list) or len(punto) != 2:
        raise ValueError('Cada punto debe contener longitud y latitud')
    longitud, latitud = punto
    if not all(type(valor) in (int, float) for valor in punto):
        raise ValueError('Las coordenadas deben ser numéricas')
    if not (-180 <= longitud <= 180 and -90 <= latitud <= 90):
        raise ValueError('Coordenadas fuera de rango')

coleccion = {
    'type': 'FeatureCollection',
    'features': [{
        'type': 'Feature',
        'properties': {'nombre': 'Bogotá–Medellín'},
        'geometry': geometria,
    }],
}
salida = Path('ruta.geojson')
salida.write_text(
    json.dumps(coleccion, ensure_ascii=False, allow_nan=False),
    encoding='utf-8',
)
print(f'{salida.resolve()} — {len(coordenadas)} puntos')
PY
```

El procedimiento modifica únicamente la representación del objeto y lo envuelve en una colección. La secuencia de coordenadas se conserva. El archivo `ruta.geojson` se vuelve a escribir si ya existe. El ejemplo espera la geometría con claves `type` y `coordinates`, tal como fue recibida en el chat.

## Importación en geojson.io

1. Abrir [geojson.io](https://geojson.io/).
2. Pulsar **Import** y seleccionar el archivo `ruta.geojson`.
3. Acercar el mapa a Colombia si la vista sigue mostrando otra región y revisar el recorrido entre Bogotá y Medellín.
4. Inspeccionar los accesos de salida y llegada y los segmentos que componen la línea.

También se puede reemplazar el contenido del panel JSON con la `FeatureCollection` completa. Las claves deben llevar comillas dobles y las coordenadas deben conservar su orden.

## Resultado conservado

El archivo pegado por el usuario contenía 8.064 coordenadas. La primera fue `[-74.0721199, 4.7108907]` y la última `[-75.5658924, 6.2476363]`. Se convirtió a una `FeatureCollection` válida y se comprobó que la geometría del archivo generado coincidiera con la recibida.

En el chat se entregaron archivos temporales llamados `bogota-medellin.geojson` y `ruta-bogota-medellin-importar.geojson`. Para conservar el resultado de forma permanente se guarda la exportación junto con la consulta que lo produjo, el criterio de peso y la fecha del dataset. El archivo de coordenadas por sí solo carece de evidencia suficiente para atribuirle el filtro de 30 toneladas.

El mapa permite revisar el trazado. La validez para un camión depende de las restricciones evaluadas y de la calidad de los datos descritas en [[03 Modelo del grafo]] y [[04 Consultas y restricciones]].
