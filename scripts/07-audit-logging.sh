#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"

# Configurable log search parameters
FRESHNESS="${FRESHNESS:-24h}"
LOG_LIMIT="${LOG_LIMIT:-20}"

# Retrieve Secret Manager administrative events
gcloud logging read \
    'log_id("cloudaudit.googleapis.com/activity") AND protoPayload.serviceName="secretmanager.googleapis.com"' \
    --project="$PROJECT_ID" \
    --freshness="$FRESHNESS" \
    --limit="$LOG_LIMIT" \
    --format="table(timestamp,protoPayload.methodName,protoPayload.authenticationInfo.principalEmail,protoPayload.resourceName)"

echo "Audit log query complete."
