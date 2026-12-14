#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t lazu-redis
haloy deploy -t lazu-postgres
haloy deploy -t lazu-telemetry
haloy deploy -t lazu-backend
haloy deploy -t lazu
haloy deploy -t lazu-jobs
