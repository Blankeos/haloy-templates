#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t alexandrie-mysql
haloy deploy -t alexandrie-rustfs
haloy deploy -t alexandrie-backend
haloy deploy -t alexandrie
