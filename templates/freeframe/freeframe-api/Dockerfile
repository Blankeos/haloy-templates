FROM ghcr.io/techiebutler/freeframe-api:1.22.0
CMD ["sh","-c","cd /workspace/apps/api && alembic upgrade head && cd /workspace && gunicorn apps.api.main:app -w ${API_WORKERS:-4} -k uvicorn.workers.UvicornWorker --bind 0.0.0.0:8000 --timeout 120 --graceful-timeout 30 --access-logfile -"]
