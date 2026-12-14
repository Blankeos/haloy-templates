#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t freeframe-postgres
haloy deploy -t freeframe-redis
haloy deploy -t freeframe-silo
haloy deploy -t freeframe-api
haloy deploy -t freeframe-worker
haloy deploy -t freeframe-email-worker
haloy deploy -t freeframe-maintenance-worker
haloy deploy -t freeframe-beat
haloy deploy -t freeframe
haloy deploy -t freeframe-gateway
