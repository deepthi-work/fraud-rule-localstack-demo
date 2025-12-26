#!/bin/bash
set -e

echo "Creating SQS queues..."

aws --endpoint-url=http://localhost:4566 sqs create-queue --queue-name fraud-queue
aws --endpoint-url=http://localhost:4566 sqs create-queue --queue-name non-fraud-queue
