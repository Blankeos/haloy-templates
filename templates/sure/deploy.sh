#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t sure-postgresql
haloy deploy -t sure-redis
haloy deploy -t sure
haloy deploy -t sure-worker
