#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t defectdojo-postgres
haloy deploy -t defectdojo-initializer
haloy deploy -t defectdojo-valkey
haloy deploy -t defectdojo-uwsgi
haloy deploy -t defectdojo-nginx
haloy deploy -t defectdojo-celerybeat
haloy deploy -t defectdojo-celeryworker
