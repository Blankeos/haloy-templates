#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; [ -f .env ] && . ./.env; set +a

# Haloy has no depends_on: deploy in dependency order.
haloy deploy -t cybedefend-files
haloy deploy -t cybedefend-init-secrets
haloy deploy -t cybedefend-postgres
haloy deploy -t cybedefend-redis
haloy deploy -t cybedefend-postgres-roles
haloy deploy -t cybedefend-storage
haloy deploy -t cybedefend-storage-init
haloy deploy -t cybedefend-permify
haloy deploy -t cybedefend-permify-schema
haloy deploy -t cybedefend-global-management
haloy deploy -t cybedefend-security-scanning
haloy deploy -t cybedefend-security-scanning-cron
haloy deploy -t cybedefend-analysis-reporting
haloy deploy -t cybedefend-analysis-reporting-worker
haloy deploy -t cybedefend-analysis-reporting-worker-reports
haloy deploy -t cybedefend-file-management
haloy deploy -t cybedefend-file-management-cron
haloy deploy -t cybedefend-external-integrations
haloy deploy -t cybedefend-external-integrations-worker
haloy deploy -t cybedefend-policy-management
haloy deploy -t cybedefend-policy-management-worker
haloy deploy -t cybedefend-gateway
haloy deploy -t cybedefend
haloy deploy -t cybedefend-scheduler-analysis-reporting
haloy deploy -t cybedefend-scheduler-external-integrations
haloy deploy -t cybedefend-mcp-redis
haloy deploy -t cybedefend-mcp
