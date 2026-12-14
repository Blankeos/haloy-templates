FROM valkey/valkey:8-alpine@sha256:bed06242130285d540e3ab29a3a4128b72a05aeef0753d89320d5c1bd9a3998f
CMD ["sh","-c","exec valkey-server --save '' --appendonly no --hide-user-data-from-log yes --maxmemory 256mb --maxmemory-policy allkeys-lru --requirepass \"${VALKEY_PASSWORD}\""]
