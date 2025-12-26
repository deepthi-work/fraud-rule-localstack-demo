#!/bin/bash
set -e

echo "Creating S3 bucket for archival..."

aws --endpoint-url=http://localhost:4566 s3 mb s3://fraud-events-archive
