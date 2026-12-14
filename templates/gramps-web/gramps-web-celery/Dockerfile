FROM ghcr.io/gramps-project/grampsweb:26.11.3
EXPOSE 8080
CMD ["celery","-A","gramps_webapi.celery","worker","--loglevel=INFO","--concurrency=2"]
