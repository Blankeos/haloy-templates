# flarepanel

Status: **partial**
Badge: ⚪ not verified

- [partial] `flarepanel-redpanda` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `flarepanel-gateway` path-routing: Haloy routes by hostname only, so app.example.com (/, /api) is served by a generated nginx target `flarepanel-gateway` that proxies each path to its service.
