FROM pgsty/mc:RELEASE.2026-09-16T00-00-00Z@sha256:cfc83108c3abb371f8fb84d99c1fdc88f8c237e022409b0081fb7c0a3be634dd
EXPOSE 8080
ENTRYPOINT ["sh","-c","exec /bin/sh -euc \"mc alias set local http://buzz-minio:9000 ${S3_ACCESS_KEY} ${S3_SECRET_KEY} && mc mb --ignore-existing local/buzz-media && mc anonymous set none local/buzz-media\""]
