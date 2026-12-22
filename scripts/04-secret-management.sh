
#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"
: "${REGION:?Region required}"
: "${SECRET_NAME:?Secret name required}"
: "${SA_EMAIL:?Service account email required}"

# Prompt for secret without displaying its value
read -r -s -p "Enter secret value: " SECRET_VALUE
echo

# Create secret with user-managed replication
printf '%s' "$SECRET_VALUE" | gcloud secrets create "$SECRET_NAME" \
    --replication-policy="user-managed" \
    --locations="$REGION" \
    --data-file=- \
    --project="$PROJECT_ID"

unset SECRET_VALUE

# Assign resource-level access
gcloud secrets add-iam-policy-binding "$SECRET_NAME" \
    --member="serviceAccount:$SA_EMAIL" \
    --role="roles/secretmanager.secretAccessor" \
    --project="$PROJECT_ID"

# Validate secret configuration
gcloud secrets describe "$SECRET_NAME" \
    --project="$PROJECT_ID"

# Validate IAM policy
gcloud secrets get-iam-policy "$SECRET_NAME" \
    --project="$PROJECT_ID"

echo "Secret management configuration complete."
