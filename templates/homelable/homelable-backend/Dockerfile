FROM ghcr.io/pouzor/homelable-backend:3.6.0
ENTRYPOINT ["/bin/sh","-c","export AUTH_PASSWORD_HASH=\"$(python -c 'import bcrypt, os; print(bcrypt.hashpw(os.environ[\"INITIAL_ADMIN_PASSWORD\"].encode(), bcrypt.gensalt()).decode())')\"\nunset INITIAL_ADMIN_PASSWORD\nexec \"$@\"\n","--"]
CMD ["uvicorn","app.main:app","--host","0.0.0.0","--port","8000"]
