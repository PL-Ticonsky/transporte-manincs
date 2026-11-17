# Neo4j y red vial OSM

Estado documentado el 17 de noviembre de 2026. El proyecto utiliza una instantánea de OpenStreetMap de Colombia para construir una base vial independiente en Neo4j. La carga contiene **9.101.814 vértices `PuntoVial` y 18.338.436 aristas dirigidas `TRAMO`**.

- [[01 Dataset y limpieza]] — fuente, archivos intermedios, depuración y comprobaciones.
- [[02 Conversion e importacion]] — conversor Python, CSV, importación masiva y acceso a la instancia.
- [[03 Modelo del grafo]] — vértices, aristas, propiedades y conectividad.
- [[04 Consultas y restricciones]] — inspección, ruta Bogotá–Medellín y filtro de 30 toneladas.
- [[05 Visualizacion en mapa]] — salida de Neo4j, conversión a GeoJSON e importación en geojson.io.

## Resultado del trabajo

| Etapa | Evidencia disponible |
|---|---|
| Inventario del dataset | 11 PBF con copias verificadas mediante SHA-256 |
| Integridad del archivo final | 0 referencias de nodos faltantes |
| Conversión a CSV | 9.101.814 nodos, 786.853 vías procesadas y 18.338.436 relaciones dirigidas |
| Importación | 116.283.963 propiedades importadas |
| Verificación de la instancia | Conteos coincidentes e índices `ONLINE` |
| Ruta Bogotá–Medellín | Consulta con `shortestPath()` que devolvió un camino en Neo4j Desktop |
| Exportación geográfica | Salida recibida con 8.064 coordenadas, convertida a GeoJSON válido |
| Filtro estricto de 30 toneladas | Captura con cero registros devueltos |
| Filtro que admite peso desconocido | Consulta propuesta en el chat, con resultado de ejecución pendiente de verificar |

La ruta calculada minimiza el número de tramos. El filtro de peso depende de la cobertura y del formato de `maxweight`. La evaluación completa de circulación de camiones requiere incorporar las restricciones pendientes descritas en [[03 Modelo del grafo]].

## Fuentes de la documentación

El código y los registros de ejecución están en `Transporte Manints/NOSQL`. Esta carpeta `nosql` reúne la documentación dentro de `Documentacion Transporte Manints`.

- [README de la carga](../../NOSQL/README.md).
- [Inventario del dataset](../../NOSQL/informes/inventario.md) y [detalle con huellas SHA-256](../../NOSQL/informes/inventario.json).
- [Conversión](../../NOSQL/informes/conversion.log), [referencias](../../NOSQL/informes/referencias.log), [importación](../../NOSQL/informes/importacion.log) y [verificación](../../NOSQL/informes/verificacion.log).
- [Conversación Base de carreteras Colombia](https://chatgpt.com/c/6afb6d02-1c64-83e9-be21-4e0ec4825993) y [conversación Query ruta camión 20 toneladas](https://chatgpt.com/c/6afb8b89-0d7c-83e8-adcf-d6352f0e2437).

Las capturas, consultas y archivos pegados en el chat de continuación aportan la evidencia de la ruta y de la conversión a GeoJSON. Esta revisión documental utilizó los registros conservados y el código fuente. Los resultados de las consultas nuevas deben comprobarse en la instancia al ejecutarlas.
