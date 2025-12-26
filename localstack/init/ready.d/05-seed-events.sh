#!/bin/bash
set -e

echo "Seeding initial fraud event..."

#aws --endpoint-url=http://localhost:4566 events put-events \
#  --entries file:///etc/localstack/init/events/fraud-event.json
