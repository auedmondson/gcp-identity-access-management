
#!/usr/bin/env bash

set -euo pipefail

# Validate Google Cloud CLI installation
if ! command -v gcloud >/dev/null 2>&1; then
    echo "Error: Google Cloud CLI is not installed."
    exit 1
fi

# Require a target project
export PROJECT_ID="${1:?Usage: source scripts/01-environment-setup.sh PROJECT_ID}"

# Configurable resource variables
export REGION="${REGION:-us-east1}"
export SERVICE_ACCOUNT="portfolio-app-sa"
export SECRET_NAME="portfolio-db-password"
export SA_EMAIL="${SERVICE_ACCOUNT}@${PROJECT_ID}.iam.gserviceaccount.com"

# Configure active project
gcloud config set project "$PROJECT_ID"

# Validate authentication and configuration
gcloud auth list
gcloud config list

# Inspect project information
gcloud projects describe "$PROJECT_ID"

echo "Environment configuration complete."
echo "Project: $PROJECT_ID"
echo "Region: $REGION"
