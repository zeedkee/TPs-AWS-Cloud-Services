#!/bin/bash
SOURCE="lecafe-assets"
DEST="lecafe-assets-backup"

KEYS=$(awslocal s3api list-objects-v2 \
  --bucket "$SOURCE" \
  --query 'Contents[].Key' \
  --output text 2>/dev/null)

if [ -z "$KEYS" ] || [ "$KEYS" = "None" ]; then
  echo "No objects found in $SOURCE"
  exit 0
fi

for key in $KEYS; do
  echo "Copying $key ..."
  awslocal s3 cp "s3://$SOURCE/$key" "s3://$DEST/$key"
done

echo "Replication complete."