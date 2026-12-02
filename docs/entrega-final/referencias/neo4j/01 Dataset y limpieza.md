# Dataset y limpieza

## Fuente

Se trabajó con datos de OpenStreetMap para Colombia. El archivo fuente conservado es `colombia-261115.osm.pbf`, con instantánea del 15 de noviembre de 2026 a las 21:22:28 UTC. El inventario registra 48.606.402 nodos, 5.337.823 vías y 38.593 relaciones OSM en ese archivo.

El formato PBF contiene puntos geográficos (`nodes`), secuencias ordenadas de puntos (`ways`) y agrupaciones o reglas (`relations`). Las etiquetas de las vías contienen información como clase de carretera, nombre, sentido de circulación y restricciones, cuando está disponible.

Los originales estaban en `/home/ticonksy/Downloads`. Se conservaron 11 copias en `Transporte Manints/NOSQL/datos`, verificadas mediante SHA-256. La huella comprueba que cada copia coincide con su original. El detalle está en el inventario JSON. [Inventario completo](../../NOSQL/informes/inventario.json).

## Archivos de la depuración

| Archivo                                         |      Nodos |      Vías | Estado registrado                            |
| ----------------------------------------------- | ---------: | --------: | -------------------------------------------- |
| `colombia-261115.osm.pbf`                       | 48.606.402 | 5.337.823 | Fuente completa                              |
| `carreteras_colombia.osm.pbf`                   | 14.365.780 | 1.161.199 | Extracto vial                                |
| `colombia_transporte_candidatas.osm.pbf`        |  9.369.573 |   841.037 | Vías candidatas para transporte              |
| `colombia_transporte_filtrado_temporal.osm.pbf` |  9.369.573 |   786.853 | Archivo intermedio filtrado                  |
| `colombia_transporte_final.osm.pbf`             |  9.101.814 |   786.853 | Entrada utilizada para Neo4j                 |
| `colombia_hgv_autorizado.osm.pbf`               |        251 |        16 | Archivo auxiliar inspeccionado correctamente |


Los cinco errores registrados fueron `Geometry error: Invalid location`. Esos auxiliares quedaron fuera de la conversión final. [Inventario de archivos](../../NOSQL/informes/inventario.md).

## Qué se puede reconstruir de la limpieza

Se recuperaron del historial local de Fish los comandos utilizados para inspeccionar y filtrar el dataset. Entre candidatas y filtrado temporal se excluyeron 54.184 vías mediante las etiquetas de acceso. El último filtro conservó las vías con `highway` y sus nodos referenciados, reduciendo 267.759 nodos y manteniendo las 786.853 vías.

La secuencia de terminal se conserva a continuación. El historial registra los comandos introducidos; los conteos y los errores de los archivos se contrastan con los informes del inventario.

El conversor añade una limpieza concreta durante la exportación. Sustituye saltos de línea y retornos de carro en las etiquetas por espacios, escribe coordenadas con siete decimales y omite parejas consecutivas con el mismo identificador o con ubicaciones inválidas. La ejecución registrada omitió cero parejas. Los límites físicos se conservan como texto. [Conversor utilizado](../../NOSQL/scripts/osm_a_neo4j.py).

## Comandos de revisión y depuración con Osmium

Los comandos se ejecutaron sobre los archivos originales en `/home/ticonksy/Downloads`. Para inspeccionar las copias conservadas se puede trabajar en `Transporte Manints/NOSQL/datos` usando los mismos nombres de archivo. Los comandos con `-o` generan los PBF intermedios indicados.

```bash
cd /home/ticonksy/Downloads
```

### Versión y contenido de la fuente

Se consultó la versión instalada y se inspeccionó el PBF con `fileinfo -e`. La inspección extendida recorre el contenido para informar conteos, límites e información de los objetos.

```bash
osmium --version

osmium fileinfo -e colombia-261115.osm.pbf
```

También aparece un intento previo con `osmium fileinfo -e colombia-latest.osm.pbf`. El archivo fuente conservado en el inventario se llama `colombia-261115.osm.pbf`.

### Extracción e inspección de las vías

Se seleccionaron las vías con la etiqueta `highway`. Después se revisó una muestra XML y se consultaron cuatro nodos por su identificador para examinar sus coordenadas y atributos.

```bash
osmium tags-filter colombia-261115.osm.pbf \
  w/highway \
  -o carreteras_colombia.osm.pbf

osmium cat carreteras_colombia.osm.pbf \
  -f osm | grep -A 20 '<way ' | head -n 80

osmium getid carreteras_colombia.osm.pbf \
  n1110651131 \
  n1110651144 \
  n1778508096 \
  n9429606593 \
  -f osm
```

### Conteos de clases, sentidos y restricciones

Se agruparon los valores de `highway` y `oneway`, y se revisó la presencia de límites físicos y etiquetas para vehículos pesados. `-t way` limita el conteo a las vías; `--sort=count-desc` ordena los resultados de mayor a menor frecuencia.

```bash
osmium tags-count \
  -t way \
  --sort=count-desc \
  carreteras_colombia.osm.pbf \
  'highway=*'

osmium tags-count -t way --sort=count-desc carreteras_colombia.osm.pbf 'oneway=*'

osmium tags-count -t way --sort=count-desc \
  carreteras_colombia.osm.pbf \
  'maxweight=*' \
  'maxweightrating=*' \
  'maxaxleload=*' \
  'maxheight=*' \
  'maxwidth=*' \
  'maxlength=*' \
  'hgv=*'

osmium tags-filter -R carreteras_colombia.osm.pbf \
  'w/maxweight' \
  -f osm | head -n 70

osmium tags-count -t relation --sort=count-desc \
  colombia-261115.osm.pbf \
  'type=*'
```

El historial también conserva el intento `osmium tags-count carreteras_colombia.osm.pbf -k highway --sort=count --reverse`. La secuencia posterior utiliza la expresión `'highway=*'` y `--sort=count-desc`, como se muestra arriba.

La inspección de `type=*` se hizo sobre las relaciones del archivo fuente completo. El conversor posterior empleó el PBF vial final, que contiene cero relaciones OSM.

### Selección de vías candidatas

Se conservaron autopistas, troncales, vías principales, secundarias, terciarias, sus enlaces y las categorías `unclassified`, `residential` y `service`. El comando deja explícita la lista seleccionada.

```bash
osmium tags-filter carreteras_colombia.osm.pbf \
  'w/highway=motorway,motorway_link,trunk,trunk_link,primary,primary_link,secondary,secondary_link,tertiary,tertiary_link,unclassified,residential,service' \
  -o colombia_transporte_candidatas.osm.pbf

osmium fileinfo -e colombia_transporte_candidatas.osm.pbf

osmium tags-count -t way --sort=count-desc \
  colombia_transporte_candidatas.osm.pbf \
  'highway=*'

osmium tags-count -t way --sort=count-desc \
  colombia_transporte_candidatas.osm.pbf \
  'access=*' \
  'vehicle=*' \
  'motor_vehicle=*' \
  'motorcar=*' \
  'hgv=*' \
  'goods=*' \
  'access:conditional=*' \
  'motor_vehicle:conditional=*' \
  'hgv:conditional=*'

osmium tags-filter -R colombia_transporte_candidatas.osm.pbf \
  'w/hgv=no' \
  'w/motor_vehicle=no' \
  -f osm | head -n 100
```

El conteo de acceso incluyó etiquetas generales, vehículos, mercancías y condiciones horarias. En esta fase se inspeccionaron sus valores. El filtro final que se muestra más adelante aplica una selección específica de prohibiciones.

### Inspección de prohibiciones y excepciones

Se creó un auxiliar con las vías que tenían alguna de las etiquetas `hgv=no`, `motor_vehicle=no` o `access=no`. Se revisaron sus atributos y los casos con autorización explícita para vehículos de motor o mercancías.

```bash
osmium tags-filter -R \
  colombia_transporte_candidatas.osm.pbf \
  'w/hgv=no' \
  'w/motor_vehicle=no' \
  'w/access=no' \
  -o colombia_restricciones_explicitas.osm.pbf

osmium fileinfo -e colombia_restricciones_explicitas.osm.pbf

osmium tags-count -t way --sort=count-desc \
  colombia_restricciones_explicitas.osm.pbf \
  'hgv=*' \
  'goods=*' \
  'motor_vehicle=*' \
  'vehicle=*' \
  'access=*' \
  'hgv:conditional=*' \
  'motor_vehicle:conditional=*'

osmium tags-filter -R \
  colombia_restricciones_explicitas.osm.pbf \
  'w/motor_vehicle=yes' \
  -f osm | head -n 110

osmium tags-filter -R \
  colombia_restricciones_explicitas.osm.pbf \
  'w/goods=yes' \
  -f osm
```

Después se separaron auxiliares por tipo de prohibición y se buscaron excepciones explícitas dentro de `access=no`.

```bash
osmium tags-filter -R \
  colombia_restricciones_explicitas.osm.pbf \
  'w/hgv=no' \
  -o colombia_hgv_prohibido.osm.pbf

osmium fileinfo -e colombia_hgv_prohibido.osm.pbf

osmium tags-filter -R \
  colombia_restricciones_explicitas.osm.pbf \
  'w/motor_vehicle=no' \
  -o colombia_motor_vehicle_prohibido.osm.pbf

osmium fileinfo -e colombia_motor_vehicle_prohibido.osm.pbf

osmium tags-filter -R \
  colombia_restricciones_explicitas.osm.pbf \
  'w/access=no' \
  -o colombia_access_prohibido.osm.pbf

osmium fileinfo -e colombia_access_prohibido.osm.pbf

osmium tags-filter -R \
  colombia_access_prohibido.osm.pbf \
  'w/motor_vehicle=yes' \
  'w/hgv=yes' \
  -o colombia_access_excepciones.osm.pbf

osmium fileinfo -e colombia_access_excepciones.osm.pbf

osmium tags-count -t way --sort=count-desc \
  colombia_access_excepciones.osm.pbf \
  'motor_vehicle=*' \
  'hgv=*' \
  'goods=*' \
  'vehicle=*' \
  'access=*'

osmium cat colombia_access_excepciones.osm.pbf \
  -f osm | grep '<tag '

osmium tags-filter \
  colombia_transporte_candidatas.osm.pbf \
  'w/hgv=yes' \
  -o colombia_hgv_autorizado.osm.pbf

osmium fileinfo -e colombia_hgv_autorizado.osm.pbf
```

Los filtros con `-R` omiten la incorporación de los objetos referenciados. Por eso estos auxiliares pueden contener vías cuyos nodos de geometría quedaron fuera. El inventario registra errores de ubicación al inspeccionar cinco de ellos. El archivo `colombia_hgv_autorizado.osm.pbf`, generado sin `-R`, registró 251 nodos y 16 vías.

### Exclusión de vías y archivo final

La opción `-i` invierte la selección. Se excluyeron las vías que coincidían con cualquiera de estas restricciones: `hgv=no,private`, `motor_vehicle=no,private`, `vehicle=no,private` o `access=no,private,permit,customers`. Después se seleccionaron las vías con `highway` del archivo temporal para producir el PBF final con sus nodos referenciados.

```bash
osmium tags-filter -i \
  colombia_transporte_candidatas.osm.pbf \
  'w/hgv=no,private' \
  'w/motor_vehicle=no,private' \
  'w/vehicle=no,private' \
  'w/access=no,private,permit,customers' \
  -o colombia_transporte_filtrado_temporal.osm.pbf

osmium tags-filter \
  colombia_transporte_filtrado_temporal.osm.pbf \
  'w/highway' \
  -o colombia_transporte_final.osm.pbf
```

El filtro es una regla de depuración por etiquetas explícitas. La inspección de excepciones quedó como análisis previo; el comando final aplica las exclusiones indicadas incluso cuando una vía pueda tener otra etiqueta de autorización más específica. La interpretación completa de prioridades de acceso y condiciones queda pendiente en el modelo de enrutamiento.

### Comprobaciones sobre el resultado final

Se revisaron el inventario extendido, la distribución de clases y la presencia de prohibiciones. También se inspeccionaron vías completas en XML y una vía concreta por su identificador.

```bash
osmium fileinfo -e colombia_transporte_final.osm.pbf

osmium tags-count -t way --sort=count-desc \
  colombia_transporte_final.osm.pbf \
  'highway=*'

osmium tags-count -t way \
  colombia_transporte_final.osm.pbf \
  'hgv=no' \
  'motor_vehicle=no' \
  'vehicle=no' \
  'access=no'

osmium cat colombia_transporte_final.osm.pbf -f osm \
  | sed -n '/<way /,/<\/way>/p' \
  | head -n 65

osmium getid colombia_transporte_final.osm.pbf \
  w8038327 -f osm

osmium cat colombia_transporte_final.osm.pbf -f osm \
  | sed -n '/<way /,/<\/way>/p' \
  | grep -B 30 -A 15 'nd ref="1110651131"'
```

El conteo final de prohibiciones quedó registrado como comando de revisión. El historial de terminal conserva la orden introducida; su salida numérica requiere volver a consultarse si se necesita incluirla como resultado. Los conteos de nodos y vías sí están conservados en el inventario.

## Integridad del archivo final

Se comprobó que los nodos referenciados por las vías existieran en el PBF final. El registro conserva este resultado.

```text
There are 9101814 nodes, 786853 ways, and 0 relations in this file.
Nodes in ways missing: 0
```

La comprobación puede repetirse con Osmium Tool desde la carpeta `NOSQL` de los datos.

```bash
osmium check-refs datos/colombia_transporte_final.osm.pbf
```

El archivo final ocupa 80.530.876 bytes y tiene esta huella SHA-256.

```text
514139965b1f6b87b0c78cfa315d368fd25d7234a1d2cdb7cf7071b9da281568
```

La integridad de referencias permite reconstruir los segmentos de las vías. La conectividad global y las condiciones de circulación requieren comprobaciones adicionales. El PBF final contiene cero relaciones OSM, por lo que la incorporación de restricciones de giro exige consultar la fuente completa. [Registro de referencias](../../NOSQL/informes/referencias.log).


