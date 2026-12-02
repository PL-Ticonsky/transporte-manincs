CREATE CONSTRAINT punto_osm_unico IF NOT EXISTS FOR (n:PuntoVial) REQUIRE n.osm_id IS UNIQUE;
MATCH (n:PuntoVial) RETURN count(n) AS total_nodos;
MATCH ()-[r:TRAMO]->() RETURN count(r) AS total_tramos;
MATCH (a:PuntoVial)-[r:TRAMO]->(b:PuntoVial) RETURN a, r, b LIMIT 25;
