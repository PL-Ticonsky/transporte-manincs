# Recepción de los CSV en Neo4j

## Qué archivos recibió

El programa Python entregó dos tablas en formato CSV. `nodes.csv` contenía los puntos de la red y `segments.csv` contenía las conexiones dirigidas entre ellos. El script `importar.sh` puso esos archivos a disposición de la herramienta de carga masiva de Neo4j. [Script de importación](../../../NOSQL/scripts/importar.sh).

La cabecera de `nodes.csv` indica qué significa cada columna.

```csv
osm_id:ID(OSM_NODE),lat:double,lon:double
```

| Parte de la cabecera | Cómo la utiliza el importador |
|---|---|
| `osm_id` | Guarda el identificador original como propiedad del vértice |
| `:ID(OSM_NODE)` | Utiliza ese identificador para resolver las conexiones del grupo `OSM_NODE` |
| `lat:double` | Guarda la latitud como número decimal de doble precisión |
| `lon:double` | Guarda la longitud como número decimal de doble precisión |

La cabecera de las relaciones comienza con los extremos y los datos numéricos del segmento.

```text
:START_ID(OSM_NODE),:END_ID(OSM_NODE),osm_way_id:long,segment_index:int,distance_m:double,...
```

Los puntos suspensivos representan las columnas de etiquetas que siguen en el archivo real. `:START_ID` identifica el vértice de salida y `:END_ID` el de llegada. Ambos usan el grupo `OSM_NODE`, definido en el CSV de nodos.

## Cómo se unieron las filas

Continuando con el ejemplo didáctico de la vía `900`, el importador recibe un nodo cuyo `osm_id` es `10` y otro cuyo `osm_id` es `20`. Cuando lee una fila de relación con inicio `10` y fin `20`, resuelve ambas referencias y crea la conexión entre esos vértices.

```text
Fila de nodes.csv con ID 10 → vértice PuntoVial con osm_id 10
Fila de nodes.csv con ID 20 → vértice PuntoVial con osm_id 20
Fila de segments.csv 10 → 20 → relación TRAMO entre ambos
```

Si varias vías comparten el identificador `20`, sus relaciones llegan al mismo vértice. Así se conserva la conectividad de OSM. La identidad de la vía se guarda en `osm_way_id` de cada relación. Las etiquetas de texto, como `maxweight` y `name`, pasan a ser propiedades de esa relación.

## Qué hizo `importar.sh`

El script empieza con `set -euo pipefail`, que hace que la ejecución se detenga ante errores de los comandos, variables sin definir o fallos en tuberías. Después cambia a la carpeta principal `NOSQL` mediante la ubicación del propio script.

```bash
cd "$(dirname "$0")/.."
image=$(docker inspect neo4j --format '{{.Image}}')
docker volume create neo4j_transporte_data >/dev/null
```

`docker inspect` obtiene la imagen del contenedor local `neo4j`. `docker volume create` prepara el volumen que almacenará la base vial. El script usa esa imagen para ejecutar un contenedor temporal de importación.

Los montajes conectan las rutas del equipo con las del contenedor.

| Montaje | Función |
|---|---|
| `neo4j_transporte_data:/data` | Guarda los archivos de la base en el volumen persistente |
| `$PWD/neo4j_import:/import:ro` | Expone los CSV dentro del contenedor con acceso de lectura |

La herramienta recibe esta instrucción central, aquí mostrada sin los parámetros de memoria del contenedor.

```text
neo4j-admin database import full neo4j
  --id-type=integer --strict=true --bad-tolerance=0
  --max-off-heap-memory=4G --threads=4
  --nodes=PuntoVial=/import/nodes.csv
  --relationships=TRAMO=/import/segments.csv
```

`neo4j` es el nombre de la base destino. `--id-type=integer` interpreta los identificadores como enteros. `--nodes=PuntoVial=...` asigna la etiqueta de los vértices. `--relationships=TRAMO=...` asigna el tipo de las aristas. Las opciones estrictas hacen que la carga exija datos válidos con tolerancia cero a registros defectuosos.

La importación completa necesita un destino vacío. El comando `bash scripts/importar.sh` corresponde a esa carga inicial. Al terminar, Docker elimina el contenedor temporal por la opción `--rm`, y el volumen conserva la base.

## Cómo quedó disponible la base

Después de importar se ejecutó `iniciar.sh`. Ese script crea las credenciales locales cuando faltan e inicia el contenedor `neo4j-transporte` con el volumen ya cargado. La conexión usada desde Neo4j Desktop es `bolt://localhost:7688`, con usuario `neo4j`. [Script de inicio](../../../NOSQL/scripts/iniciar.sh).

Desktop se conecta a esa instancia para enviar consultas Cypher y mostrar los resultados. Para volver a levantar el contenedor creado se usa `docker start neo4j-transporte`.

## Cómo se comprobó la recepción

`verificar.sh` ejecuta las comprobaciones contra la instancia mediante `cypher-shell`. Sus operaciones principales son las siguientes.

1. Crea la restricción única `punto_osm_unico` sobre `PuntoVial.osm_id` si hace falta.
2. Espera a que los índices estén disponibles con `db.awaitIndexes(300)`.
3. Cuenta vértices y aristas.
4. Consulta relaciones de muestra y sus distancias.
5. Prueba una ruta corta y muestra el estado de los índices.

La importación registró 9.101.814 nodos, 18.338.436 relaciones y 116.283.963 propiedades. La verificación confirmó los conteos, índices `ONLINE` y una ruta de muestra de un salto de 7,047 metros. [Script de verificación](../../../NOSQL/scripts/verificar.sh), [importación](../../../NOSQL/informes/importacion.log) y [resultados](../../../NOSQL/informes/verificacion.log).
