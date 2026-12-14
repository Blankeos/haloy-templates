#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t keygen-ce-postgres
haloy deploy -t keygen-ce-redis
haloy deploy -t keygen-ce-setup
haloy deploy -t keygen-ce-migrate
haloy deploy -t keygen-ce-web
haloy deploy -t keygen-ce-worker
haloy deploy -t keygen-ce-portal
