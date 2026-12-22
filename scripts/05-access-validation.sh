
#!/usr/bin/env bash

set -euo pipefail

: "${PROJECT_ID:?Run environment setup first}"
: "${SECRET_NAME:?Secret name required}"
: "${SA_EMAIL:?Service account email required}"

# Test authorized secret retrieval
echo "Testing authorized secret access..."

if gcloud secrets versions access latest \
    --secret="$SECRET_NAME" \
    --impersonate-service-account="$SA_EMAIL" \
    --project="$PROJECT_ID" > /dev/null; then

    echo "PASS: Authorized secret retrieval."
else
    echo "FAIL: Secret retrieval unsuccessful."
    exit 1
fi

# Test unauthorized metadata access
echo "Testing restricted metadata access..."

if RESULT=$(gcloud secrets describe "$SECRET_NAME" \
    --impersonate-service-account="$SA_EMAIL" \
    --project="$PROJECT_ID" 2>&1); then

    echo "FAIL: Unexpected metadata access."
    exit 1

elif [[ "$RESULT" == *"PERMISSION_DENIED"* && \
        "$RESULT" == *"secretmanager.secrets.get"* ]]; then

    echo "PASS: Metadata access correctly denied."
else
    echo "INCONCLUSIVE: Unexpected error."
    printf '%s\n' "$RESULT"
    exit 1
fi

echo "Least-privilege validation complete."
