#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t nod-postgres
haloy deploy -t nod-runtime
haloy deploy -t nod-browser
haloy deploy -t nod-workspace-network
haloy deploy -t nod-workspace
haloy deploy -t nod
