FROM alpine/openssl:3.5.4
EXPOSE 8080
ENTRYPOINT ["sh","-c"]
CMD ["test -f /signing/nolvi-signing.p12 || (openssl req -x509 -newkey rsa:2048 -keyout /tmp/key.pem -out /tmp/cert.pem -days 3650 -nodes -subj \"/CN=Nolvi Self-Host\" && openssl pkcs12 -export -out /signing/nolvi-signing.p12 -inkey /tmp/key.pem -in /tmp/cert.pem -passout env:SIGNING_P12_PASSPHRASE && chmod 644 /signing/nolvi-signing.p12)"]
