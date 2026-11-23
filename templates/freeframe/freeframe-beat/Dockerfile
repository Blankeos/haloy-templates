FROM ghcr.io/techiebutler/freeframe-api:1.22.0
EXPOSE 8080
CMD ["sh","-c","celery -A apps.api.tasks.celery_app beat --loglevel=INFO -s /tmp/celerybeat-schedule"]
