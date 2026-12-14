# linedesk

Status: **manual**
Badge: ⚪ not verified

- [partial] `linedesk-livekit` host-ports: published host ports (7881:7881, 7882:7882/udp, 5060:5060/tcp, 10000-10100:10000-10100/udp) are not exposed by Haloy; use `haloy tunnel` or add a domain
- [manual] `linedesk-livekit-sip` unsupported-network_mode: custom network_mode has no Haloy equivalent
- [partial] `linedesk-proxy` internal-ref-to-public: linedesk-proxy is reached by hostname from another service but has a domain; with rolling deploys its container name changes
