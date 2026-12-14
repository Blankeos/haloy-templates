FROM pineconeteam/pg_pinecone:pg18
CMD ["/bin/sh","-c","unset PGHOST PGPORT\nmkdir -p /docker-entrypoint-initdb.d\nprintf '%s\\n' 'CREATE EXTENSION IF NOT EXISTS vector;' 'CREATE EXTENSION IF NOT EXISTS pg_pinecone;' > /docker-entrypoint-initdb.d/00-pg-pinecone.sql\nexec docker-entrypoint.sh postgres -c shared_preload_libraries=pg_pinecone\n"]
