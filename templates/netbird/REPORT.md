# netbird

Status: **partial**
Badge: ⚪ not verified

- [partial] `netbird-server` host-ports: published host ports (3478/udp) are not exposed by Haloy; use `haloy tunnel` or add a domain
- [partial] `netbird-gateway` path-routing: Haloy routes by hostname only, so app.example.com (/, /api, /oauth2, /relay, /ws-proxy) is served by a generated nginx target `netbird-gateway` that proxies each path to its service.
