#!/usr/bin/env bash
set -euo pipefail
echo "Stopping app ..."

if docker compose version >/dev/null 2>&1; then
  docker compose stop
else
  docker stop myapp-web 2>/dev/null || true
  docker stop myapp-redis 2>/dev/null || true
fi

echo "Stopped."
