#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
docker exec -i neo4j-transporte sh -c 'export NEO4J_PASSWORD="${NEO4J_AUTH#neo4j/}"; exec cypher-shell -u neo4j --format plain' <<'CYPHER'
CREATE CONSTRAINT punto_osm_unico IF NOT EXISTS FOR (n:PuntoVial) REQUIRE n.osm_id IS UNIQUE;
CALL db.awaitIndexes(300);
MATCH (n:PuntoVial) RETURN count(n) AS total_nodos;
MATCH ()-[r:TRAMO]->() RETURN count(r) AS total_tramos;
MATCH (a:PuntoVial)-[r:TRAMO]->(b:PuntoVial) RETURN a.osm_id AS origen,b.osm_id AS destino,r.osm_way_id AS via,r.distance_m AS metros LIMIT 5;
MATCH (a:PuntoVial)-[r:TRAMO]->(b:PuntoVial) WITH a,b LIMIT 1 MATCH p=shortestPath((a)-[:TRAMO*..5]->(b)) RETURN length(p) AS saltos, reduce(metros=0.0,r IN relationships(p)|metros+r.distance_m) AS distancia_m;
SHOW INDEXES YIELD name,state RETURN name,state;
CYPHER
