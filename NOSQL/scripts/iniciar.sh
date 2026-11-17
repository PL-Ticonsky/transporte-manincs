#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
image=$(docker inspect neo4j --format '{{.Image}}')
if [ ! -f .env.neo4j ]; then
  umask 077
  python -c 'import secrets; print("NEO4J_AUTH=neo4j/" + secrets.token_urlsafe(24))' > .env.neo4j
fi
docker run -d --name neo4j-transporte --restart unless-stopped --memory=6g \
  -p 127.0.0.1:7475:7474 -p 127.0.0.1:7688:7687 \
  -v neo4j_transporte_data:/data --env-file .env.neo4j \
  -e NEO4J_server_memory_heap_initial__size=1G \
  -e NEO4J_server_memory_heap_max__size=2G \
  -e NEO4J_server_memory_pagecache_size=2G \
  -e NEO4J_server_bolt_advertised__address=localhost:7688 \
  -e NEO4J_server_http_advertised__address=localhost:7475 "$image"
