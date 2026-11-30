FROM ghcr.io/ente/server:c2e571c599222ef6f8349dcc638bf23e0d885e21
ENTRYPOINT ["/bin/sh","-c"]
CMD ["set -e\nif [ ! -f /config/keys.env ]; then\n  {\n    echo \"export ENTE_KEY_ENCRYPTION=$(head -c 32 /dev/urandom | base64 | tr -d '\\n')\"\n    echo \"export ENTE_KEY_HASH=$(head -c 64 /dev/urandom | base64 | tr -d '\\n')\"\n    echo \"export ENTE_JWT_SECRET=$(head -c 32 /dev/urandom | base64 | tr -d '\\n' | tr '+/' '-_')\"\n  } > /config/keys.env\nfi\n. /config/keys.env\nexec ./museum\n"]
