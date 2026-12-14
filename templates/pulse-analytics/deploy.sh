#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t pulse-analytics-postgres
haloy deploy -t pulse-analytics-clickhouse
haloy deploy -t pulse-analytics-redis
haloy deploy -t pulse-analytics
haloy deploy -t pulse-analytics-pulse-runner
haloy deploy -t pulse-analytics-pulse-runner-picture
