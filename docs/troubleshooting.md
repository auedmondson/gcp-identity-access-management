
# Troubleshooting and Technical Resolutions

## Overview

This document describes technical challenges encountered
during the implementation of the Google Cloud Identity
and Access Management project, including root cause
analysis, remediation, and validation.

## Incident 01: Missing Active Project Configuration

### Issue
Google Cloud CLI commands requiring a project context
failed because an active project had not been configured.

### Root Cause
The authenticated Cloud Shell environment did not have
a default project assigned to the CLI configuration.

### Resolution

    gcloud config set project PROJECT_ID

### Validation

    gcloud config list
    gcloud projects describe PROJECT_ID

### Outcome
Project-level resource inspection and administrative
operations were successfully restored.

## Incident 02: Organization Policy Restriction

### Issue
Secret Manager deployment using automatic replication
failed with a FAILED_PRECONDITION error.

### Root Cause
An enforced organization policy restricted permitted
resource locations. Global replication was not allowed.

### Investigation

    gcloud org-policies describe gcp.resourceLocations \
        --project=PROJECT_ID \
        --effective

The Organization Policy API required enablement before
the effective policy could be inspected.

### Resolution
Reconfigured the secret to use user-managed replication
in the permitted us-east1 region.

    gcloud secrets create portfolio-db-password \
        --replication-policy=user-managed \
        --locations=us-east1 \
        --data-file=-

The command requires secret data through standard input.

### Validation

    gcloud secrets describe portfolio-db-password

### Outcome
Secret deployment succeeded while maintaining
compliance with organizational governance requirements.

### Architectural Lesson
Cloud resource deployments must account for inherited
organization policies. Governance restrictions should
be investigated rather than bypassed.

## Incident 03: Secret Retrieval Output Error

### Issue
Secret retrieval through service account impersonation
encountered a local output-file error when using
the --out-file=/dev/null argument.

### Root Cause
The CLI could not write the requested output using
the specified output-file mechanism.

### Resolution
Replaced the output-file argument with standard shell
output redirection.

    gcloud secrets versions access latest \
        --secret=portfolio-db-password \
        --impersonate-service-account="$SA_EMAIL" \
        > /dev/null

### Validation

    echo $?

### Outcome
An exit code of 0 confirmed successful secret retrieval
without displaying the secret value.

## Key Lessons

- Validate authentication and project context before
  deploying resources.
- Inspect effective organization policies when resource
  deployment fails.
- Apply resource-level permissions instead of broad
  project-level access.
- Validate access using the intended workload identity.
- Avoid exposing sensitive values during testing.
- Document environmental constraints and remediation.
