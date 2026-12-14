#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t flarepanel-redis
haloy deploy -t flarepanel-clickhouse
haloy deploy -t flarepanel-redpanda
haloy deploy -t flarepanel-migrate
haloy deploy -t flarepanel-app
haloy deploy -t flarepanel-dashboard
haloy deploy -t flarepanel-gateway
