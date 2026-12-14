FROM ghcr.io/flarepanel-dev/flarepanel-api:1.0.0
EXPOSE 8080
CMD ["sh","-c","bun ./scripts/migrate-sqlite.ts && bun ./scripts/migrate-code.ts"]
