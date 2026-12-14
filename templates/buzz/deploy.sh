#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t buzz-postgres
haloy deploy -t buzz-redis
haloy deploy -t buzz-minio
haloy deploy -t buzz-minio-init
haloy deploy -t buzz
