#!/bin/bash
# This script runs once on first boot as root.
# It sets up the Le Cafe ordering application environment.

yum update -y
yum install -y aws-cli

mkdir -p /opt/lecafe

cat > /opt/lecafe/config.env << 'ENVEOF'
APP_NAME=lecafe-ordering
S3_BUCKET=lecafe-assets
SQS_QUEUE=lecafe-orders
AWS_REGION=us-east-1
ENVEOF

# Pull the app config from S3 using the instance's IAM role credentials
# No access keys needed — the metadata service provides them automatically
aws s3 cp s3://lecafe-assets/app/config.txt /opt/lecafe/app-config.txt \
  --region us-east-1

echo "Le Café bootstrap complete." >> /var/log/lecafe-setup.log