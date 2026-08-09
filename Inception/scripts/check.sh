#!/bin/bash
set -eu

NGINX_IMG=${NGINX_IMG:-my-nginx-image}
NGINX_TAG=${NGINX_TAG:-latest}
NGINX_NETWORK=${NGINX_NETWORK:-nginx-network}
NGINX_VOLUMES=(nginx-html nginx-conf nginx-logs)

MARIADB_IMG=${MARIADB_IMG:-my-mariadb-image}
MARIADB_TAG=${MARIADB_TAG:-latest}
MARIADB_NETWORK=${MARIADB_NETWORK:-mariadb-network}
MARIADB_VOLUMES=(mariadb-data mariadb-conf mariadb-logs mariadb-socket)

echo "Checking image..."
if docker image inspect "${NGINX_IMG}:${NGINX_TAG}" >/dev/null 2>&1; then
  echo "  Image ${NGINX_IMG}:${NGINX_TAG}: OK"
else
  echo "  Image ${NGINX_IMG}:${NGINX_TAG}: MISSING" >&2
  exit 2
fi

echo "Checking network..."
if docker network inspect "${NGINX_NETWORK}" >/dev/null 2>&1; then
  echo "  Network ${NGINX_NETWORK}: OK"
else
  echo "  Network ${NGINX_NETWORK}: MISSING" >&2
  exit 3
fi

echo "Checking volumes..."
missing=0
for v in "${NGINX_VOLUMES[@]}"; do
  if docker volume inspect "$v" >/dev/null 2>&1; then
    mp=$(docker volume inspect --format '{{.Mountpoint}}' "$v" 2>/dev/null || echo "-")
    echo "  Volume $v: OK (mountpoint: $mp)"
  else
    echo "  Volume $v: MISSING" >&2
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then exit 4; fi
echo "All checks passed."