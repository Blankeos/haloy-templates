FROM keygen/api:v1.7.5@sha256:278c5db64340d23a0b5b594aa101afa76668e93c550b4dad395e2119b1914031
COPY scripts/database.rb /opt/keygen/database.rb
EXPOSE 8080
ENTRYPOINT ["bundle","exec","ruby","/opt/keygen/database.rb"]
CMD ["migrate"]
