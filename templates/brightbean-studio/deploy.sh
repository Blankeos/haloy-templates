#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t brightbean-studio-postgres
haloy deploy -t brightbean-studio-migrate
haloy deploy -t brightbean-studio-app
haloy deploy -t brightbean-studio-worker
