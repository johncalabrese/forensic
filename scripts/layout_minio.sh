#!/usr/bin/env bash
set -euo pipefail

# Create the S3 bucket layout for Parquet files
BUCKET=${1:?Need S3 bucket name}
PREFIX=${2:-parquet/ethereum/mainnet}

aws s3api create-bucket --bucket "$BUCKET"

# Create the directory structure
for dir in blocks transactions logs; do
  aws s3api put-object --bucket "$BUCKET" --key "${PREFIX}/${dir}/"
done

# Set up lifecycle rules
aws s3api put-bucket-lifecycle-configuration --bucket "$BUCKET" --lifecycle-configuration '{
  "Rules": [{
    "ID": "parquet-ttl",
    "Status": "Enabled",
    "Filter": {},
    "NoncurrentVersionExpiration": { "NoncurrentDays": 30 }
  }]
}'
