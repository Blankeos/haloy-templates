# rakazo

Status: **manual**
Badge: ⚪ not verified

- [partial] `rakazo-postgres` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `rakazo-supervisor` docker-sock: mounts the host Docker socket (works as a plain bind mount, but gives the container control of every container on the server)
- [partial] `rakazo-worker` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [manual] `rakazo-secrets` unsupported-cap_add: extra capabilities has no Haloy equivalent
- [partial] `rakazo-secrets` shell-var-in-env: RAKAZO_START contains a literal $VAR meant for the container shell; Haloy would interpolate it, so it was omitted
- [partial] unset-vars: 315 optional vars have no value in template.toml and were left empty/omitted: REALTIME_DATABASE_URL, DB_POOL_MAX, ENCRYPTION_KEY, ENCRYPTION_MASTER_KEYS, MASTER_KEY_PROVIDER, AWS_KMS_KEY_ARN, AWS_KMS_ACCESS_KEY_ID, AWS_KMS_SECRET_ACCESS_KEY, ...
