#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t semantius-postgres
haloy deploy -t semantius-pgbouncer
haloy deploy -t semantius-idp
haloy deploy -t semantius-jwks-fetch
haloy deploy -t semantius-postgrest
haloy deploy -t semantius-scalar
haloy deploy -t semantius-nginx
haloy deploy -t semantius
