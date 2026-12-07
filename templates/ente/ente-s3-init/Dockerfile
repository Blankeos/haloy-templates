FROM amazon/aws-cli:2.42.6
EXPOSE 8080
ENTRYPOINT ["sh","-c","for b in b2-eu-cen wasabi-eu-central-2-v3 scw-eu-fr-v3; do aws --endpoint-url http://ente-s3:9000 s3api head-bucket --bucket $b 2>/dev/null || aws --endpoint-url http://ente-s3:9000 s3 mb s3://$b || exit 1; done; aws --endpoint-url http://ente-s3:9000 s3 ls"]
