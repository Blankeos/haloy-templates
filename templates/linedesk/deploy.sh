#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t linedesk-postgres
haloy deploy -t linedesk-electric
haloy deploy -t linedesk-api
haloy deploy -t linedesk-web
haloy deploy -t linedesk-redis
haloy deploy -t linedesk-livekit
haloy deploy -t linedesk-proxy
haloy deploy -t linedesk-livekit-sip
haloy deploy -t linedesk-agent
