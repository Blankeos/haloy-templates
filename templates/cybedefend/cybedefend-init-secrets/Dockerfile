FROM node:26.12.1-alpine3.24@sha256:40cd011b55415bc894e45b02fdd5a5dfde056921b7d23a64c74f80497af48797
COPY secret-key /run/cybedefend-master/secret-key
EXPOSE 8080
CMD ["node","/opt/cybedefend/runtime/derive-secrets.mjs","/run/cybedefend-secrets","/run/cybedefend"]
