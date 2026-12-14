FROM ${POSTGRES_IMAGE:-postgres:16@sha256:e17e86066e5ef83e0952a9347f5c792b7ece00972e2aa787a6986f471b3dd3d5}
EXPOSE 8080
ENTRYPOINT ["sh","/run/rakazo-secrets/start","docker-entrypoint.sh"]
CMD ["postgres"]
