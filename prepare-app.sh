#!/usr/bin/env bash
set -euo pipefail

echo "Preparing app ..."
docker network create myapp_net 2>/dev/null || true
docker volume create myapp_redis_data >/dev/null
docker build -t myapp-web:1.0 .
echo "Done."
