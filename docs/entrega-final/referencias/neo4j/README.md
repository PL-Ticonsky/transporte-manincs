# NOSQL — Red vial de Colombia

Preparado el 16 de noviembre de 2026 siguiendo la conversación «Base de carreteras Colombia». Base independiente de PostgreSQL y de la instancia Neo4j existente.

## Archivos

- `datos/`: copias de los 11 PBF de Downloads. Los originales se conservan allí. Las copias se verificaron mediante SHA-256.
- `scripts/osm_a_neo4j.py`: conversor original descargado de la conversación.
- `neo4j_import/nodes.csv` y `segments.csv`: grafo generado del PBF final.
- `scripts/importar.sh`: importación masiva a un volumen independiente; no permite sobrescribir una base existente.
- `scripts/iniciar.sh`: arranque de la instancia independiente; genera una contraseña aleatoria si no existe.
- `consultas.cypher`: restricción de unicidad, conteos y muestra visual.
- `informes/`: inventario, resultados y registros de ejecución.
- `.env.neo4j`: credencial local, excluida de Git y accesible únicamente por el propietario.

## Fuente y modelo

Entrada: `datos/colombia_transporte_final.osm.pbf`. Instantánea OSM: 2026-11-15 21:22:28 UTC. Contiene 9.101.814 nodos, 786.853 ways y 0 relaciones OSM. La comprobación `osmium check-refs` no encontró referencias faltantes.

Cada nodo es `PuntoVial {osm_id, lat, lon}`. Cada pareja consecutiva de puntos de una vía genera una o dos relaciones `TRAMO`, según el sentido. La distancia geodésica se calcula con Haversine, en metros. Se conservan el identificador de la vía, el índice del segmento y las etiquetas presentes en el conversor. Los identificadores OSM se importan como enteros.

## Acceso

- Navegador: http://localhost:7475
- Conexión Bolt: bolt://localhost:7688
- Usuario: `neo4j`
- Contraseña: la parte posterior a `NEO4J_AUTH=neo4j/` en `.env.neo4j`.
- Contenedor: `neo4j-transporte`.
- Volumen: `neo4j_transporte_data`.

Los puertos se publican solo en la máquina local. La imagen es exactamente la de la instancia `neo4j` existente al ejecutar los procedimientos. La base se almacena en el volumen Docker, no dentro del vault.

## Repetir los procedimientos

Desde esta carpeta:

```bash
.venv-neo4j/bin/python scripts/osm_a_neo4j.py datos/colombia_transporte_final.osm.pbf
bash scripts/importar.sh
bash scripts/iniciar.sh
```

La conversión vuelve a escribir los CSV. La importación exige un destino vacío; no ejecutar sobre la base ya importada. Para iniciar una instancia ya creada, usar `docker start neo4j-transporte`. No borrar el volumen para volver a iniciarla.

## Alcance y límites del grafo

Esta es la primera representación académica de la conversación, no un enrutador de camiones validado. `reversible` y `alternating` se representan provisionalmente en ambos sentidos. Se aplica el sentido implícito de rotondas, pero el conversor no implementa todas las reglas implícitas por clase de vía ni excepciones por tipo de vehículo. Restricciones de giro, horarios, barreras y restricciones físicas no se evalúan para calcular rutas. Las etiquetas de límites se conservan como texto, sin convertir unidades. La distancia de un tramo no equivale a tiempo de viaje.

El PBF final carece de relaciones OSM; para incorporar restricciones de giro será necesario volver a la fuente completa. Se conserva esa fuente en `datos/colombia-261115.osm.pbf`. Los cinco archivos auxiliares con error de ubicación al inspeccionarlos están señalados en el inventario; no se usaron para convertir el grafo.

La API REST y la adaptación futura de PostgreSQL son etapas posteriores de la conversación y no forman parte de esta carga inicial.

## Referencias

- [Conversación de origen](https://chatgpt.com/c/6afb6d02-1c64-83e9-be21-4e0ec4825993)
- [Importación oficial de Neo4j](https://neo4j.com/docs/operations-manual/current/import/)
- [Operaciones de Neo4j en Docker](https://neo4j.com/docs/operations-manual/current/docker/operations/)
- Datos © colaboradores de OpenStreetMap, bajo ODbL: https://www.openstreetmap.org/copyright

## Resultado verificado

Importación completada: 9.101.814 nodos, 18.338.436 relaciones y 116.283.963 propiedades. Los conteos consultados en Neo4j coinciden. Restricción única `punto_osm_unico` e índices ONLINE. Consulta de ruta de muestra: un salto, 7,047 metros. Esta prueba confirma una conexión de muestra; no certifica conectividad global ni viabilidad para camiones.

Ejecutar `bash scripts/verificar.sh` para repetir las comprobaciones. Resultados en `informes/verificacion.log`.
