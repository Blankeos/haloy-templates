#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t netbird-config-init
haloy deploy -t netbird-server
haloy deploy -t netbird-dashboard
haloy deploy -t netbird-gateway
