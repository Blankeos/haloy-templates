#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t leaka-postgres
haloy deploy -t leaka-redis
haloy deploy -t leaka-backend
haloy deploy -t leaka-frontend
haloy deploy -t leaka
haloy deploy -t leaka-worker
haloy deploy -t leaka-demo-app
