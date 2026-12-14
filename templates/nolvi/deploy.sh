#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t nolvi-postgres
haloy deploy -t nolvi-signing-init
haloy deploy -t nolvi-api
haloy deploy -t nolvi-facturx
haloy deploy -t nolvi-web
haloy deploy -t nolvi-portal
haloy deploy -t nolvi-caddy
