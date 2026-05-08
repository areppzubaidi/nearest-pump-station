#!/bin/bash
TIMESTAMP=\20260508-215814
BUCKET="nearest-pump-backup-xxxxx"  # Replace with actual bucket name

# Backup Docker logs
docker logs nearest-pump > /tmp/app-\.log

# Upload to S3
aws s3 cp /tmp/app-\.log s3://\/logs/
aws s3 cp /etc/nginx/nginx.conf s3://\/configs/nginx.conf-\

echo "Backup completed"
