#!/bin/bash
set -e

echo "Cleaning up resources..."

aws --endpoint-url=http://localhost:4566 events delete-event-bus --name fraud-event-bus
aws --endpoint-url=http://localhost:4566 sqs delete-queue --queue-url http://localhost:4566/000000000000/fraud-queue
aws --endpoint-url=http://localhost:4566 sqs delete-queue --queue-url http://localhost:4566/000000000000/non-fraud-queue
aws --endpoint-url=http://localhost:4566 s3 rb s3://fraud-events-archive --force
