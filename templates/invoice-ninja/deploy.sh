#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t invoice-ninja-mysql
haloy deploy -t invoice-ninja-redis
haloy deploy -t invoice-ninja-app
haloy deploy -t invoice-ninja-server
