
#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"
: "${SECRET_NAME:?Secret name required}"
: "${SA_EMAIL:?Service account email required}"

echo "WARNING: This operation deletes project resources."
echo "Project: $PROJECT_ID"
echo "Secret: $SECRET_NAME"
echo "Service account: $SA_EMAIL"

read -r -p "Type DELETE to confirm: " CONFIRMATION

if [[ "$CONFIRMATION" != "DELETE" ]]; then
    echo "Cleanup cancelled."
    exit 0
fi

# Remove resource-level IAM binding
gcloud secrets remove-iam-policy-binding "$SECRET_NAME" \
    --member="serviceAccount:$SA_EMAIL" \
    --role="roles/secretmanager.secretAccessor" \
    --project="$PROJECT_ID"

# Delete secret and its versions
gcloud secrets delete "$SECRET_NAME" \
    --project="$PROJECT_ID" \
    --quiet

# Delete dedicated service account
gcloud iam service-accounts delete "$SA_EMAIL" \
    --project="$PROJECT_ID" \
    --quiet

echo "Project-created resources removed."
