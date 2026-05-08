#!/bin/bash
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BUCKET="nearest-pump-backup-xxxxx"  # Replace with actual bucket name

# Backup Docker logs (run on the EC2 instance)
docker logs nearest-pump > /tmp/app-$TIMESTAMP.log

# Upload to S3
aws s3 cp /tmp/app-$TIMESTAMP.log s3://$BUCKET/logs/
aws s3 cp /etc/nginx/nginx.conf s3://$BUCKET/configs/nginx.conf-$TIMESTAMP

echo "Backup completed"
