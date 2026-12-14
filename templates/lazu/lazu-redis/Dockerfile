FROM redis:7-alpine
CMD ["sh","-c","exec redis-server --requirepass \"${REDIS_PASSWORD}\" --maxmemory 256mb --maxmemory-policy noeviction --appendonly yes --appendfsync everysec"]
