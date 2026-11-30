#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t almog-evolution-api-postgres
haloy deploy -t almog-evolution-api-redis
haloy deploy -t almog-evolution-api
