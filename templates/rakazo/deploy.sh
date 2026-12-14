#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t rakazo-secrets
haloy deploy -t rakazo-postgres
haloy deploy -t rakazo-computer
haloy deploy -t rakazo-data-init
haloy deploy -t rakazo-supervisor
haloy deploy -t rakazo-migrate
haloy deploy -t rakazo-api
haloy deploy -t rakazo-worker
haloy deploy -t rakazo-web
