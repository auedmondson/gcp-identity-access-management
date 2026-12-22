
#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"
: "${SERVICE_ACCOUNT:?Service account name required}"
: "${SA_EMAIL:?Service account email required}"

# Create dedicated workload identity
gcloud iam service-accounts create "$SERVICE_ACCOUNT" \
    --display-name="Portfolio Application Service Account" \
    --description="Least-privilege identity for secret retrieval" \
    --project="$PROJECT_ID"

# Validate service account
gcloud iam service-accounts describe "$SA_EMAIL" \
    --project="$PROJECT_ID"

echo "Service account configuration complete."
