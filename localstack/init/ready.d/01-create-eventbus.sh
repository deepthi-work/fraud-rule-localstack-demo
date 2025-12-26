#!/bin/bash
set -e

echo "Creating fraud event bus..."

aws --endpoint-url=http://localhost:4566 events create-event-bus \
  --name fraud-event-bus
