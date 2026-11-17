# Python para la salida GeoJSON

## Qué se recibió después de consultar la ruta

Neo4j devolvió un camino entre los puntos elegidos para Bogotá y Medellín. Para representar ese camino sobre un mapa se extrajeron las coordenadas de sus vértices en el orden del recorrido.

La expresión Cypher usada para formar la geometría fue la siguiente.

```cypher
RETURN {
  type: 'LineString',
  coordinates: [p IN nodes(ruta) | [p.lon, p.lat]]
} AS geojson;
```

`nodes(ruta)` entrega los nodos del camino en orden. La expresión entre corchetes obtiene la longitud y latitud de cada uno. `LineString` indica que se dibujará una línea uniendo los puntos consecutivos.

El texto copiado desde Neo4j tenía las claves `coordinates` y `type` sin comillas. Python preparó ese formato para producir un archivo JSON válido. El procedimiento completo para ejecutarlo está en [Visualización en mapa](../05%20Visualizacion%20en%20mapa.md).

## Funciones utilizadas en la conversión

| Función u operación | Para qué se utilizó |
|---|---|
| `Path(...).read_text()` | Leer la geometría guardada desde la salida de Neo4j |
| `re.sub()` | Añadir las comillas que faltaban en las claves `coordinates` y `type` |
| `json.loads()` | Interpretar el texto corregido como una estructura de Python |
| `isinstance()`, `len()` y comprobaciones numéricas | Revisar que hubiera al menos dos puntos con coordenadas válidas |
| Creación de diccionarios y listas | Envolver la geometría en una `Feature` dentro de una `FeatureCollection` |
| `json.dumps()` | Convertir la estructura final a JSON válido |
| `Path(...).write_text()` | Guardar el archivo `.geojson` que se importa en el visor |

Estas son funciones de bibliotecas de Python y operaciones utilizadas en la conversión. El ejemplo documentado las ejecuta de forma secuencial.

## Preparación del texto

`read_text(encoding='utf-8')` lee el archivo `ruta_neo4j.txt`. Después se usa esta sustitución.

```python
texto = re.sub(
    r'([,{]\s*)(coordinates|type)(\s*:)',
    r'\1"\2"\3',
    texto,
)
```

La expresión localiza esas dos claves cuando aparecen después de una llave de apertura o una coma y antes de los dos puntos. Los grupos conservan los espacios y signos del texto. La sustitución añade las comillas alrededor del nombre de la clave.

Por ejemplo, `type: "LineString"` pasa a ser `"type": "LineString"`. El formato recibido ya tenía los valores y las coordenadas en una representación compatible con JSON. La corrección está preparada para ese caso concreto.

## Lectura y validación de la geometría

```python
geometria = json.loads(texto)
```

`json.loads()` permite acceder a `geometria['type']` y `geometria['coordinates']`. Si el texto sigue teniendo un error de JSON, la lectura falla y permite revisar la copia de origen.

El procedimiento reproducible comprueba que el tipo sea `LineString`, que existan al menos dos puntos y que cada punto contenga dos números. Comprueba también que la longitud esté entre −180 y 180 y que la latitud esté entre −90 y 90.

Estas revisiones ayudan a detectar datos incompletos o fuera de rango. La secuencia sigue el orden de la ruta que devolvió Neo4j.

## Construcción del archivo geográfico

La geometría se introduce en una colección con una sola ruta.

```python
coleccion = {
    'type': 'FeatureCollection',
    'features': [{
        'type': 'Feature',
        'properties': {'nombre': 'Bogotá–Medellín'},
        'geometry': geometria,
    }],
}
```

`geometry` contiene los puntos. `properties` guarda información descriptiva. La propiedad `nombre` identifica la ruta al inspeccionarla en el visor. `features` reúne las figuras que dibujará el archivo.

Después se guarda la salida.

```python
salida.write_text(
    json.dumps(coleccion, ensure_ascii=False, allow_nan=False),
    encoding='utf-8',
)
```

`ensure_ascii=False` conserva directamente los caracteres de Bogotá y Medellín. `allow_nan=False` exige valores numéricos compatibles con JSON al escribir. La salida se guarda en UTF-8 con extensión `.geojson`.

## Qué llegó al mapa

La geometría recibida en el chat tenía 8.064 puntos. La conversión entregada conservó esas coordenadas y se verificó la igualdad entre la geometría recibida y la guardada en el archivo generado. El procedimiento reproducible de la documentación también se probó con los dos archivos pegados por el usuario.

Para dibujar el resultado se abre [geojson.io](https://geojson.io/) y se selecciona el archivo mediante **Import**. El visor une las coordenadas sobre el mapa. El criterio de ruta y las restricciones evaluadas corresponden a la consulta Cypher que produjo el camino. La exportación conserva ese resultado.
