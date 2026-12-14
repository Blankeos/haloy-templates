FROM mher/flower:2.2.0
CMD ["sh","-c","exec celery --broker=redis://flower-redis:6379/0 flower --port=5555 \"--basic_auth=admin:${INLINE_PASSWORD_16}\""]
