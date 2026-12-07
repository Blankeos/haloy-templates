#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t relaticle-postgres
haloy deploy -t relaticle-redis
haloy deploy -t relaticle
haloy deploy -t relaticle-horizon
haloy deploy -t relaticle-scheduler
haloy deploy -t relaticle-reverb
