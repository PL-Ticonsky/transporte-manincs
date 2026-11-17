# Operación de la limpieza

## Qué se recibió

El archivo `colombia-261115.osm.pbf` contiene los objetos OSM de la fuente utilizada. Un `node` aporta un identificador y coordenadas. Un `way` guarda una lista ordenada de referencias a esos nodos y etiquetas que describen la vía. Las relaciones OSM pueden agrupar objetos y expresar reglas adicionales.

Antes de convertir la información al grafo se redujo el archivo a las vías elegidas para el prototipo de transporte. Los comandos recuperados del historial se ejecutaron desde `/home/ticonksy/Downloads`. La lista completa se conserva en [Dataset y limpieza](../01%20Dataset%20y%20limpieza.md).

## Cómo se revisó el contenido

| Comando | Para qué se utilizó |
|---|---|
| `osmium --version` | Identificar la versión de la herramienta instalada |
| `osmium fileinfo -e` | Leer el archivo y obtener información y conteos de sus objetos |
| `osmium tags-count` | Contar los valores de etiquetas como `highway`, `oneway`, `hgv` y `maxweight` |
| `osmium cat -f osm` | Convertir una muestra a XML legible para revisar nodos y vías |
| `osmium getid` | Buscar objetos concretos por su identificador |
| `osmium tags-filter` | Crear archivos que contienen los objetos seleccionados por sus etiquetas |
| `osmium check-refs` | Comprobar si existen los nodos que las vías referencian |

Por ejemplo, `osmium getid ... w8038327 -f osm` permite leer la vía `8038327`. El prefijo `w` indica que se busca una vía. Los prefijos `n` se usaron para consultar nodos.

Los filtros se combinaron con herramientas de terminal como `head`, `grep` y `sed` para limitar o localizar fragmentos de la salida XML.

## Cómo se construyó el archivo final

Primero se seleccionaron las vías con `highway` para obtener `carreteras_colombia.osm.pbf`. Después se eligieron las clases de carretera utilizadas en el prototipo.

```bash
osmium tags-filter carreteras_colombia.osm.pbf \
  'w/highway=motorway,motorway_link,trunk,trunk_link,primary,primary_link,secondary,secondary_link,tertiary,tertiary_link,unclassified,residential,service' \
  -o colombia_transporte_candidatas.osm.pbf
```

La expresión comienza con `w/` para seleccionar vías. Los valores separados por comas indican las clases aceptadas. `-o` establece el archivo de salida. El resultado de candidatas contenía 841.037 vías.

Se inspeccionaron las etiquetas de acceso y se generaron auxiliares con prohibiciones y autorizaciones. Algunos filtros auxiliares usaron `-R`, que omite la incorporación de los objetos referenciados. Eso permite revisar etiquetas de vías, pero puede dejar sus nodos fuera del archivo. El inventario registra errores de ubicación al inspeccionar cinco auxiliares.

A continuación se excluyeron las vías con las siguientes prohibiciones explícitas.

```bash
osmium tags-filter -i \
  colombia_transporte_candidatas.osm.pbf \
  'w/hgv=no,private' \
  'w/motor_vehicle=no,private' \
  'w/vehicle=no,private' \
  'w/access=no,private,permit,customers' \
  -o colombia_transporte_filtrado_temporal.osm.pbf
```

`-i` invierte la selección. Una vía que coincidiera con alguna de esas expresiones quedaba excluida. Se pasó de 841.037 a 786.853 vías. La regla aplica las exclusiones escritas en el comando. El análisis completo de prioridades entre autorizaciones, prohibiciones y condiciones requiere reglas adicionales.

Finalmente se conservaron las vías con `highway` del archivo temporal y sus nodos referenciados.

```bash
osmium tags-filter \
  colombia_transporte_filtrado_temporal.osm.pbf \
  'w/highway' \
  -o colombia_transporte_final.osm.pbf
```

La última selección mantuvo 786.853 vías y redujo el total de nodos de 9.369.573 a 9.101.814. La comprobación de referencias del archivo final dio cero nodos faltantes. [Inventario](../../../NOSQL/informes/inventario.md) y [comprobación de referencias](../../../NOSQL/informes/referencias.log).

## Limpieza aplicada después con Python

El conversor recibe `colombia_transporte_final.osm.pbf` y aplica estas operaciones durante la escritura de los CSV.

- `clean()` sustituye retornos de carro y saltos de línea de las etiquetas por espacios.
- `node()` comprueba que cada nodo tenga una ubicación válida antes de exportarlo.
- `way()` omite parejas consecutivas con el mismo identificador o con alguna ubicación inválida.
- La escritura fija siete decimales para coordenadas y redondea las distancias a tres decimales en metros.

Los campos ausentes se escriben vacíos. Los valores de `maxweight`, altura y otros límites se conservan como texto. El criterio de 30 toneladas se aplica posteriormente en Cypher. La función `clean()` se ocupa de la representación del texto exportado.
