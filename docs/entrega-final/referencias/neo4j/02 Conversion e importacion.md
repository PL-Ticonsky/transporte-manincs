# Conversión e importación a Neo4j

## Conversor utilizado

`NOSQL/scripts/osm_a_neo4j.py` transforma el PBF depurado en dos archivos CSV. Está implementado en Python con PyOsmium. El entorno conservado registra `osmium==4.3.2`. El script recibe el PBF como argumento y permite elegir la carpeta de salida mediante `--output`. [Código fuente completo](../../NOSQL/scripts/osm_a_neo4j.py) y [dependencias](../../NOSQL/requirements.txt).

| Componente | Función |
|---|---|
| `distance_m()` | Calcula la distancia Haversine entre coordenadas, usando un radio terrestre de 6.371.008,8 metros |
| `clean()` | Sustituye retornos de carro y saltos de línea por espacios |
| `RoadCsvExporter.node()` | Exporta los nodos con ubicación válida |
| `RoadCsvExporter.way()` | Recorre parejas consecutivas, determina sentidos y exporta relaciones |
| `main()` | Valida la entrada, crea los CSV y ejecuta el procesamiento con `locations=True` e índice `flex_mem` |

Cada vía aporta sus etiquetas a todos sus segmentos. La distancia se redondea a tres decimales en metros. `segment_index` comienza en cero y conserva la posición de la pareja dentro de la secuencia original, incluso al exportar el sentido inverso. El procesamiento usa un índice de coordenadas en memoria.

## Sentidos de circulación

| Valor o condición | Relaciones generadas por pareja consecutiva |
|---|---|
| `oneway=yes`, `true` o `1` | Una relación en el orden de los nodos |
| `oneway=-1` | Una relación en el sentido inverso |
| Sin `oneway`, con `junction=roundabout` o `circular` | Una relación en el orden de los nodos |
| Resto de valores, incluido campo ausente | Dos relaciones, una por sentido |

Los valores `reversible` y `alternating` reciben provisionalmente dos sentidos en esta implementación. La aplicación completa de reglas implícitas y excepciones por vehículo queda pendiente.

## Conversión a CSV

Los comandos se ejecutan desde la carpeta que contiene los datos y scripts.

```bash
cd '/home/ticonksy/Documents/Obsidian Vault/Transporte Manints/NOSQL'
.venv-neo4j/bin/python scripts/osm_a_neo4j.py datos/colombia_transporte_final.osm.pbf
```

Si se prepara un entorno nuevo, se puede crear e instalar la dependencia de conversión con estos comandos.

```bash
python -m venv .venv-neo4j
.venv-neo4j/bin/python -m pip install osmium==4.3.2
```

La conversión vuelve a escribir `neo4j_import/nodes.csv` y `neo4j_import/segments.csv`. La cabecera de los nodos es la siguiente.

```csv
osm_id:ID(OSM_NODE),lat:double,lon:double
```

La cabecera de las relaciones define los extremos, tipos numéricos y atributos de las vías.

```csv
:START_ID(OSM_NODE),:END_ID(OSM_NODE),osm_way_id:long,segment_index:int,distance_m:double,highway,name,ref,maxspeed,maxweight,maxheight,maxwidth,maxlength,maxaxleload,hgv,access,motor_vehicle,surface,oneway,junction,access_conditional,motor_vehicle_conditional,hgv_conditional
```

`OSM_NODE` vincula los extremos de las relaciones con los identificadores del CSV de nodos. La opción de importación `--id-type=integer` conserva esos identificadores como enteros. Los campos de etiquetas sin tipo explícito se importan como texto.

El registro de conversión conserva este resultado.

```text
Nodos: 9,101,814; ways: 786,853; relaciones dirigidas: 18,338,436
Pares invalidos omitidos: 0
```

## Importación masiva

El script `importar.sh` obtiene el identificador de imagen del contenedor local `neo4j` y ejecuta la importación sobre el volumen `neo4j_transporte_data`. Asigna la etiqueta `PuntoVial` a los nodos y el tipo `TRAMO` a las relaciones. La base destino se llama `neo4j`. [Script de importación](../../NOSQL/scripts/importar.sh).

```bash
bash scripts/importar.sh
```

La operación utiliza `neo4j-admin database import full` con `--id-type=integer`, `--strict=true` y `--bad-tolerance=0`. El contenedor de importación tiene 8 GB de límite de memoria, heap de 2 GB, hasta 4 GB fuera del heap y cuatro hilos. El destino debe estar vacío para realizar una carga inicial.

El resultado conservado fue de 9.101.814 nodos, 18.338.436 relaciones y 116.283.963 propiedades. El registro informa `IMPORT DONE in 27s 684ms`. Ese tiempo corresponde a la importación registrada. La conversión del PBF es una etapa previa. [Registro de importación](../../NOSQL/informes/importacion.log).

## Inicio y conexión

Para crear el contenedor después de la primera importación se utiliza el script de inicio.

```bash
bash scripts/iniciar.sh
```

El script crea `.env.neo4j` con una contraseña aleatoria si el archivo todavía no existe, y arranca `neo4j-transporte` usando el volumen importado. El contenedor dispone de 6 GB de límite, heap inicial de 1 GB, máximo de 2 GB y page cache de 2 GB. [Script de inicio](../../NOSQL/scripts/iniciar.sh).

| Parámetro | Valor |
|---|---|
| Contenedor | `neo4j-transporte` |
| Volumen | `neo4j_transporte_data` |
| Base | `neo4j` |
| Conexión desde Neo4j Desktop | `bolt://localhost:7688` |
| Acceso HTTP local | `http://localhost:7475` |
| Usuario | `neo4j` |
| Credencial | Archivo local `.env.neo4j` |

Los puertos se publican en la interfaz local. La contraseña se consulta en el archivo de credenciales y se introduce en la conexión de Desktop. La información vial reside en el volumen Docker.

Para iniciar el contenedor que ya existe se utiliza el siguiente comando.

```bash
docker start neo4j-transporte
```

## Verificación

El script de verificación crea la restricción única de `osm_id`, espera a los índices, consulta los conteos y prueba una conexión de muestra.

```bash
bash scripts/verificar.sh
```

El registro informa índices `ONLINE`, los conteos esperados y una ruta de muestra de un salto con 7,047 metros. El script incluye una operación de esquema al crear la restricción si hace falta. Las consultas de inspección de solo lectura están en [[04 Consultas y restricciones]]. [Script](../../NOSQL/scripts/verificar.sh) y [resultado](../../NOSQL/informes/verificacion.log).
