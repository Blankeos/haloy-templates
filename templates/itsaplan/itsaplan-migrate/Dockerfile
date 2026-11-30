FROM ghcr.io/croffasia/itsaplan-api:${VERSION:-1.10.0}
EXPOSE 8080
CMD ["bun","run","packages/db/src/migrate.ts"]
