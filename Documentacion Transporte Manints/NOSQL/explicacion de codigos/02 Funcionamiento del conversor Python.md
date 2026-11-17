# Funcionamiento del conversor Python

## Entrada y salida

El programa `osm_a_neo4j.py` recibe el PBF final y crea `nodes.csv` y `segments.csv`. La ejecución utilizada parte de la carpeta `NOSQL` de los datos.

```bash
.venv-neo4j/bin/python scripts/osm_a_neo4j.py datos/colombia_transporte_final.osm.pbf
```

La salida predeterminada es `neo4j_import`. Se puede elegir otra carpeta mediante `--output`. Al ejecutarlo de nuevo, los CSV de esa carpeta se vuelven a escribir. [Código fuente](../../../NOSQL/scripts/osm_a_neo4j.py).

## Bibliotecas utilizadas

| Biblioteca | Trabajo que realiza |
|---|---|
| `argparse` | Lee la ruta del PBF y la opción `--output` de la terminal |
| `pathlib.Path` | Comprueba archivos, crea directorios y abre las salidas |
| `osmium` | Lee los objetos del PBF y resuelve las coordenadas de los puntos de cada vía |
| `csv` | Escribe filas y gestiona separadores y comillas de los archivos CSV |
| `math` | Realiza el cálculo de distancias entre coordenadas |

## `main()` organiza el trabajo

1. Recibe los argumentos introducidos al ejecutar el programa.
2. Comprueba que el PBF exista. Si falta, muestra un error de argumento.
3. Crea la carpeta de salida y abre los dos CSV en UTF-8.
4. Escribe sus cabeceras, que indican los nombres de propiedades y los tipos que leerá Neo4j.
5. Crea el objeto `RoadCsvExporter`, entregándole los dos escritores CSV.
6. Le pide a PyOsmium que recorra el PBF.
7. Imprime los contadores de nodos, vías, relaciones y parejas omitidas.

La lectura comienza con esta instrucción del programa.

```python
exporter.apply_file(str(args.pbf), locations=True, idx='flex_mem')
```

`locations=True` permite disponer de las coordenadas al recorrer los puntos de una vía. `flex_mem` selecciona el índice usado para resolverlas en memoria. PyOsmium llama a los métodos `node()` y `way()` del exportador a medida que procesa los objetos correspondientes.

La instrucción `if __name__ == '__main__': main()` inicia ese recorrido cuando se ejecuta el archivo desde la terminal.

## `RoadCsvExporter.__init__()` prepara el exportador

La clase hereda de `osmium.SimpleHandler`. Eso le permite recibir los objetos que PyOsmium va leyendo. Su constructor guarda un escritor para los nodos y otro para las relaciones, e inicia cuatro contadores en cero.

| Contador | Qué cuenta |
|---|---|
| `nodes` | Nodos con ubicación válida escritos en el CSV |
| `ways` | Vías recibidas por el método `way()` |
| `edges` | Relaciones dirigidas escritas |
| `missing_segments` | Parejas omitidas por identificador repetido o ubicación inválida |

## `node()` escribe los vértices

Para cada nodo OSM recibido, comprueba su ubicación y escribe una fila con el identificador, la latitud y la longitud.

```python
if node.location.valid():
    self.node_writer.writerow((
        node.id,
        f'{node.location.lat:.7f}',
        f'{node.location.lon:.7f}',
    ))
    self.nodes += 1
```

El formato `.7f` conserva siete cifras decimales en el texto de las coordenadas. El identificador OSM permite conectar este punto con los segmentos que lo mencionen.

## `clean()` prepara las etiquetas

```python
def clean(value):
    return str(value or '').replace('\r', ' ').replace('\n', ' ')
```

La función convierte el valor a texto y sustituye los saltos de línea por espacios. Por ejemplo, un nombre escrito como `Vía principal` y `sector norte` en líneas separadas termina en una sola línea. Un valor ausente se representa como texto vacío. El escritor `csv.writer` se encarga de las comas y comillas que necesite cada campo.

## `way()` transforma una vía en segmentos

Primero toma las etiquetas y determina los sentidos de circulación. `.strip().lower()` prepara el valor de `oneway` quitando espacios externos y pasando el texto a minúsculas.

| Condición | Sentidos generados |
|---|---|
| `yes`, `true` o `1` | Orden original de los puntos |
| `-1` | Orden inverso |
| Sin `oneway` y con `junction=roundabout` o `circular` | Orden original |
| Resto de los casos | Ambos sentidos |

Después recoge las etiquetas que conservará cada segmento y aplica `clean()` a cada valor. Entre ellas están `highway`, `name`, `maxweight`, `hgv`, `access` y las etiquetas condicionales.

La vía se recorre por parejas consecutivas.

```python
refs = way.nodes
for i in range(len(refs) - 1):
    a, b = refs[i], refs[i + 1]
```

Como ejemplo didáctico, una vía `900` con nodos `10, 20, 30` produce las parejas `10–20` y `20–30`. Si tiene doble sentido, se escriben cuatro relaciones dirigidas.

| Inicio | Fin | Vía | `segment_index` |
|---:|---:|---:|---:|
| 10 | 20 | 900 | 0 |
| 20 | 10 | 900 | 0 |
| 20 | 30 | 900 | 1 |
| 30 | 20 | 900 | 1 |

Antes de escribir una pareja se comprueba que sus extremos tengan identificadores distintos y ubicaciones válidas. Si falla la comprobación, se incrementa `missing_segments` y se continúa con la siguiente pareja.

Para cada pareja válida, el programa calcula la distancia y escribe una fila por sentido. La fila contiene inicio, fin, identificador de vía, índice, distancia y las etiquetas de la vía. El índice conserva la posición original incluso cuando la relación va en sentido inverso.

## `distance_m()` calcula los metros

La función recibe latitud y longitud de los dos extremos. Convierte los ángulos a radianes mediante `math.radians()` y aplica la fórmula Haversine con `sin`, `cos`, `sqrt` y `asin`. Usa un radio terrestre de 6.371.008,8 metros.

`min(1.0, math.sqrt(a))` limita el argumento para absorber pequeños errores de redondeo numérico. El resultado representa la distancia entre los dos puntos sobre una esfera. La suma de estas distancias aproxima el recorrido siguiendo los segmentos de la vía.

## Qué entregó Python

La ejecución conservada informa 9.101.814 nodos, 786.853 vías y 18.338.436 relaciones dirigidas, con cero parejas inválidas omitidas. Los CSV quedan listos para que el importador de Neo4j cree el grafo. [Resultado de la conversión](../../../NOSQL/informes/conversion.log).
