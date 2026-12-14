#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t openarchiver-postgres
haloy deploy -t openarchiver-valkey
haloy deploy -t openarchiver-meilisearch
haloy deploy -t openarchiver-tika
haloy deploy -t openarchiver-open-archiver
