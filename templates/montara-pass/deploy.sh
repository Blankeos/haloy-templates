#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t montara-pass-postgres
haloy deploy -t montara-pass-redis
haloy deploy -t montara-pass-api
haloy deploy -t montara-pass-web
