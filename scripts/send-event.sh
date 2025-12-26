#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: ./send-event.sh <event-file>"
  exit 1
fi

aws --endpoint-url=http://localhost:4566 events put-events --entries file://$1
