
#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"
: "${SECRET_NAME:?Secret name required}"

# Inspect resource hierarchy
gcloud projects get-ancestors "$PROJECT_ID"

# Inspect effective resource location policy
gcloud org-policies describe gcp.resourceLocations \
    --project="$PROJECT_ID" \
    --effective

# Inspect project-level organization policies
gcloud org-policies list \
    --project="$PROJECT_ID"

# Apply resource classification labels
gcloud secrets update "$SECRET_NAME" \
    --update-labels=environment=development,application=portfolio,managed-by=cli \
    --project="$PROJECT_ID"

# Validate resource labels
gcloud secrets describe "$SECRET_NAME" \
    --format="yaml(labels)" \
    --project="$PROJECT_ID"

echo "Governance inspection complete."
