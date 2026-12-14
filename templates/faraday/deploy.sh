#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t faraday-db
haloy deploy -t faraday-redis
haloy deploy -t faraday
haloy deploy -t faraday-worker
haloy deploy -t faraday-beat
