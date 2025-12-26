#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: ./poll-queue.sh <queue-name>"
  exit 1
fi

aws --endpoint-url=http://localhost:4566 sqs receive-message \
  --queue-url http://localhost:4566/000000000000/$1 \
  --max-number-of-messages 5
