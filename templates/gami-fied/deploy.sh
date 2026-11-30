#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t gami-fied-postgres
haloy deploy -t gami-fied-redis
haloy deploy -t gami-fied-migration
haloy deploy -t gami-fied-api
haloy deploy -t gami-fied-worker
haloy deploy -t gami-fied-dashboard
