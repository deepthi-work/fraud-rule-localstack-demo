#!/bin/bash
set -e

echo "Creating EventBridge rules..."

FRAUD_QUEUE_ARN=$(aws --endpoint-url=http://localhost:4566 sqs get-queue-attributes \
  --queue-url http://localhost:4566/000000000000/fraud-queue \
  --attribute-names QueueArn \
  --query 'Attributes.QueueArn' \
  --output text)

NON_FRAUD_QUEUE_ARN=$(aws --endpoint-url=http://localhost:4566 sqs get-queue-attributes \
  --queue-url http://localhost:4566/000000000000/non-fraud-queue \
  --attribute-names QueueArn \
  --query 'Attributes.QueueArn' \
  --output text)

# ----------------------------
# FRAUD RULE: High amount
# ----------------------------
aws --endpoint-url=http://localhost:4566 events put-rule \
  --name high-amount-rule \
  --event-bus-name fraud-event-bus \
  --event-pattern file:///etc/localstack/init/rules/high-amount-rule.json

aws --endpoint-url=http://localhost:4566 events put-targets \
  --rule high-amount-rule \
  --event-bus-name fraud-event-bus \
  --targets "Id"="1","Arn"="$FRAUD_QUEUE_ARN"

# ----------------------------
# FRAUD RULE: Risky country
# ----------------------------
aws --endpoint-url=http://localhost:4566 events put-rule \
  --name risky-country-rule \
  --event-bus-name fraud-event-bus \
  --event-pattern file:///etc/localstack/init/rules/risky-country-rule.json

aws --endpoint-url=http://localhost:4566 events put-targets \
  --rule risky-country-rule \
  --event-bus-name fraud-event-bus \
  --targets "Id"="1","Arn"="$FRAUD_QUEUE_ARN"

# ==================================================
# DEFAULT RULE (NO FRAUD MATCH) → NON-FRAUD QUEUE
# ==================================================
aws --endpoint-url=http://localhost:4566 events put-rule \
  --name non-fraud-default-rule \
  --event-bus-name fraud-event-bus \
  --event-pattern file:///etc/localstack/init/rules/non-fraud-default-rule.json

aws --endpoint-url=http://localhost:4566 events put-targets \
  --rule non-fraud-default-rule \
  --event-bus-name fraud-event-bus \
  --targets "Id"="1","Arn"="$NON_FRAUD_QUEUE_ARN"
