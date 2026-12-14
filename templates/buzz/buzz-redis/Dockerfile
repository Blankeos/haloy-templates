FROM redis:7-alpine
CMD ["sh","-c","exec redis-server --appendonly yes --requirepass \"${REDIS_PASSWORD}\""]
