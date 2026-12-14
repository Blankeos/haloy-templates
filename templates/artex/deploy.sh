#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t artex-postgres
haloy deploy -t artex-runner
haloy deploy -t artex
haloy deploy -t artex-worker
haloy deploy -t artex-egress-proxy
