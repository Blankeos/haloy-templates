FROM docker:29-cli
EXPOSE 8080
ENTRYPOINT ["sh","-c","docker run --rm --entrypoint cat \"$NAKAMA_IMAGE\" /app/scripts/nakama-updater.sh > /tmp/updater.sh && exec sh /tmp/updater.sh"]
