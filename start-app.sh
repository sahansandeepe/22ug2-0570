#!/usr/bin/env bash
set -euo pipefail
echo "Starting app ..."

if docker compose version >/dev/null 2>&1; then
  docker compose up -d
else
  docker run -d --name myapp-redis --network myapp_net     -p 6379:6379     -v myapp_redis_data:/data     -v "$(pwd)/redis.conf:/usr/local/etc/redis/redis.conf:ro"     --restart unless-stopped     redis:7-alpine redis-server /usr/local/etc/redis/redis.conf

  docker run -d --name myapp-web --network myapp_net     -p 5000:5000     -e REDIS_HOST=myapp-redis -e REDIS_PORT=6379 -e PORT=5000     --restart unless-stopped     myapp-web:1.0
fi

echo "The app is available at http://localhost:5000"
