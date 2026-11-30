FROM redpandadata/redpanda:v25.1.4
COPY redpanda/bootstrap.yaml /etc/redpanda/.bootstrap.yaml
EXPOSE 8080
CMD ["redpanda","start","--kafka-addr=internal://0.0.0.0:9092","--advertise-kafka-addr=internal://flarepanel-redpanda:9092","--rpc-addr=0.0.0.0:33145","--advertise-rpc-addr=flarepanel-redpanda:33145","--smp=1","--memory=1G","--mode=dev-container","--default-log-level=warn"]
