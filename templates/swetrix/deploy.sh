#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t swetrix-redis
haloy deploy -t swetrix-clickhouse
haloy deploy -t swetrix-api
haloy deploy -t swetrix
haloy deploy -t swetrix-nginx-proxy
