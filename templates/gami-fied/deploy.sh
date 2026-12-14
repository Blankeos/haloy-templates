#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t gami-fied-gami-postgres
haloy deploy -t gami-fied-gami-redis
haloy deploy -t gami-fied-gami-migration
haloy deploy -t gami-fied-gami-api
haloy deploy -t gami-fied-gami-worker
haloy deploy -t gami-fied-gami-dashboard
