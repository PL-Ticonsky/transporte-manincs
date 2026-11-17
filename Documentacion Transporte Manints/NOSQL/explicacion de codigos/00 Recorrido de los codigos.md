# Recorrido de los códigos

Esta carpeta explica la operación de los programas utilizados para pasar de los datos OSM al grafo de Neo4j y después a un archivo que permite visualizar la ruta sobre un mapa. La explicación sigue el código y los comandos conservados en el proyecto.

## Orden del proceso

```text
Fuente OSM de Colombia (.osm.pbf)
    ↓ comandos de Osmium
Archivo vial depurado (.osm.pbf)
    ↓ osm_a_neo4j.py
nodes.csv + segments.csv
    ↓ importar.sh
Base neo4j con PuntoVial y TRAMO
    ↓ iniciar.sh y verificar.sh
Instancia disponible y comprobada
    ↓ consulta Cypher de ruta
Coordenadas ordenadas del camino
    ↓ conversión de texto con Python
Archivo .geojson
    ↓ Import en geojson.io
Ruta dibujada sobre el mapa
```

Cada paso entrega la entrada que usa el siguiente. La selección de las vías se realiza con Osmium. Python transforma los puntos y las vías seleccionadas en filas CSV. La herramienta de importación de Neo4j convierte esas filas en los elementos del grafo.

## Lectura por etapas

- [[01 Operacion de la limpieza]] explica qué se inspeccionó, qué vías se seleccionaron y cómo se llegó al archivo final.
- [[02 Funcionamiento del conversor Python]] recorre las funciones, la clase exportadora y la escritura de los CSV.
- [[03 Recepcion de los CSV en Neo4j]] explica las cabeceras, la unión de los extremos, el contenedor y las comprobaciones.
- [[04 Python para la salida GeoJSON]] explica la conversión del texto de Neo4j al archivo que se importa en el mapa.

Los comandos completos de limpieza se conservan en [Dataset y limpieza](../01%20Dataset%20y%20limpieza.md). Las consultas de rutas están en [Consultas y restricciones](../04%20Consultas%20y%20restricciones.md).

## Resultados registrados

El conversor procesó 9.101.814 nodos y 786.853 vías, y generó 18.338.436 relaciones dirigidas. La carga registró cero parejas de puntos inválidas omitidas. Neo4j confirmó los conteos y la disponibilidad de los índices. La exportación de la ruta recibida en el chat contenía 8.064 coordenadas.

Esta documentación explica la implementación existente. Los límites de peso siguen almacenados como texto, y las consultas deben interpretarlos según el criterio elegido. La ruta de ejemplo usa `shortestPath()`, que busca el menor número de tramos. [Registros de conversión](../../../NOSQL/informes/conversion.log) y [verificación](../../../NOSQL/informes/verificacion.log).
