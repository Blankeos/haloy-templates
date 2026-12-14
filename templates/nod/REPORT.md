# nod

Status: **manual**
Badge: ⚪ not verified

- [manual] `nod` unsupported-env_file: env_file (inline the values) has no Haloy equivalent
- [partial] `nod` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [partial] `nod-runtime` docker-sock: mounts the host Docker socket (works as a plain bind mount, but gives the container control of every container on the server)
- [partial] `nod-browser` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
- [manual] `nod-workspace` unsupported-network_mode: custom network_mode has no Haloy equivalent
- [manual] `nod-workspace-network` unsupported-cap_add: extra capabilities has no Haloy equivalent
- [partial] `nod-workspace-network` healthcheck: command-style healthcheck dropped (Haloy supports HTTP path checks only)
