FROM redis:7.4.12-alpine3.21@sha256:c5d34a98396a4775e223c74e929162c35c5a2182901ba26b50ade939941ce14b
ENTRYPOINT ["sh","-c","password=\"$(cat /run/cybedefend-secrets/redis-password)\" && [ -n \"$password\" ] || { echo \"redis: /run/cybedefend-secrets/redis-password is missing or empty\" >&2; exit 1; }\nexec docker-entrypoint.sh redis-server - --appendonly yes <<EOF\nrequirepass $password\nEOF\n"]
