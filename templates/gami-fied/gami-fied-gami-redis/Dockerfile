FROM redis:7-alpine
CMD ["sh","-c","exec redis-server --appendonly yes --maxmemory-policy noeviction --requirepass \"$REDIS_PASSWORD\""]
