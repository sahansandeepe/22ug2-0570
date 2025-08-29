#!/usr/bin/env bash
set -euo pipefail
echo "Removing app resources ..."

if docker compose version >/dev/null 2>&1; then
  docker compose down -v --rmi local || true
fi

docker rm -f myapp-web myapp-redis 2>/dev/null || true
docker image rm myapp-web:1.0 2>/dev/null || true
docker network rm myapp_net 2>/dev/null || true
docker volume rm myapp_redis_data 2>/dev/null || true

echo "Removed."
