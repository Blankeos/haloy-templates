FROM ${RAKAZO_IMAGE:-ghcr.io/elie222/rakazo/app}:${RAKAZO_IMAGE_TAG:-v0.15.0}
ENTRYPOINT ["sh","/run/rakazo-secrets/start","docker-entrypoint.sh"]
CMD ["node_modules/.bin/vite","preview","--host","0.0.0.0","--port","5173"]
