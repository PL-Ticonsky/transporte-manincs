#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
image=$(docker inspect neo4j --format '{{.Image}}')
docker volume create neo4j_transporte_data >/dev/null
docker run --rm --memory=8g --env HEAP_SIZE=2G \
  -v neo4j_transporte_data:/data \
  -v "$PWD/neo4j_import:/import:ro" \
  "$image" neo4j-admin database import full neo4j \
  --id-type=integer --strict=true --bad-tolerance=0 \
  --max-off-heap-memory=4G --threads=4 \
  --nodes=PuntoVial=/import/nodes.csv \
  --relationships=TRAMO=/import/segments.csv
