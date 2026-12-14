FROM ${RAKAZO_IMAGE:-ghcr.io/elie222/rakazo/app}:${RAKAZO_IMAGE_TAG:-v0.15.0}
EXPOSE 8080
ENTRYPOINT ["sh","/run/rakazo-secrets/start","docker-entrypoint.sh"]
CMD ["node","--enable-source-maps","--max-semi-space-size=64","dist/index.js"]
