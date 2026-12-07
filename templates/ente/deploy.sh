#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t ente-postgres
haloy deploy -t ente-s3
haloy deploy -t ente-s3-init
haloy deploy -t ente-museum
haloy deploy -t ente
haloy deploy -t ente-albums
