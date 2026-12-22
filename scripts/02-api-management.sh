
#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"

# Enable required APIs
gcloud services enable \
    iam.googleapis.com \
    iamcredentials.googleapis.com \
    secretmanager.googleapis.com \
    orgpolicy.googleapis.com \
    logging.googleapis.com \
    --project="$PROJECT_ID"

# Validate enabled services
gcloud services list \
    --enabled \
    --project="$PROJECT_ID"

echo "API configuration complete."
