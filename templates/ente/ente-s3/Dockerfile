FROM chrislusf/seaweedfs:4.52
ENTRYPOINT ["sh","-c","exec /bin/sh -ec \"mkdir -p /etc/seaweedfs\nprintf '{\\\"identities\\\":[{\\\"name\\\":\\\"ente\\\",\\\"credentials\\\":[{\\\"accessKey\\\":\\\"enteadmin\\\",\\\"secretKey\\\":\\\"%s\\\"}],\\\"actions\\\":[\\\"Admin\\\",\\\"Read\\\",\\\"Write\\\",\\\"List\\\",\\\"Tagging\\\"]}]}' \\\"${S3_SECRET}\\\" > /etc/seaweedfs/s3.json\nexec weed server -dir=/storage -ip.bind=0.0.0.0 -master.volumeSizeLimitMB=1024 -volume.max=0 -s3 -s3.port=9000 -s3.config=/etc/seaweedfs/s3.json\n\""]
CMD []
