#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t silentsuite-web
haloy deploy -t silentsuite-init
haloy deploy -t silentsuite-postgres
haloy deploy -t silentsuite-server
haloy deploy -t silentsuite
