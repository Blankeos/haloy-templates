# cybedefend

Status: **manual**
Badge: ⚪ not verified

- [manual] `cybedefend-postgres` unsupported-cap_add: extra capabilities has no Haloy equivalent
- [manual] `cybedefend-init-secrets` unsupported-cap_add: extra capabilities has no Haloy equivalent
- [manual] `cybedefend-storage` unsupported-cap_add: extra capabilities has no Haloy equivalent
- [partial] `cybedefend-permify` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-global-management` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-security-scanning` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-analysis-reporting` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-file-management` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-external-integrations` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-policy-management` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-policy-management-worker` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `cybedefend-storage` internal-ref-to-public: cybedefend-storage is reached by hostname from another service but has a domain; with rolling deploys its container name changes
- [partial] unset-vars: 20 optional vars have no value in template.toml and were left empty/omitted: EMAIL_HOST, EMAIL_PORT, EMAIL_SECURE, EMAIL_USER, EMAIL_PASSWORD, EMAIL_FROM, GITHUB_APP_ID, GITHUB_PRIVATE_KEY, ...
