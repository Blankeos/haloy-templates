FROM ghcr.io/ary0520/leaka-backend:0.1.1
EXPOSE 8080
CMD ["celery","-A","app.celery_app.celery_app","worker","-B","-s","/tmp/celerybeat-schedule","--loglevel=info","--concurrency=2"]
