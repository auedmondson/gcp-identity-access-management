
# Google Cloud Identity & Access Management

## Project Overview

This project demonstrates the implementation of a secure, governed Google Cloud environment using identity and access management, service account impersonation, resource-level permissions, Secret Manager, and Cloud Audit Logs.

The solution applies least-privilege access principles while maintaining compliance with organizational resource location policies.

## Business Scenario

An organization requires a secure method for application workloads to retrieve sensitive database credentials without granting unnecessary administrative permissions or relying on persistent service account keys.

This project demonstrates how Google Cloud IAM and Secret Manager can address this requirement through a simulated workload identity.

## Solution Architecture

![Architecture Diagram](architecture/architecture-diagram.png)

## Technologies Used

| Technology | Purpose |
|---|---|
| Google Cloud IAM | Identity and access management |
| Service Accounts | Workload identity |
| Secret Manager | Secure credential storage |
| Organization Policy | Resource governance |
| Cloud Shell | Administrative environment |
| Google Cloud CLI | Resource configuration and validation |
| Cloud Audit Logs | Administrative activity auditing |
| Cloud Monitoring | Operational visibility |

## Implementation

### 1. Environment Configuration
- Inspected the Google Cloud project environment.
- Validated authentication and CLI configuration.
- Resolved missing active project configuration.
- Reviewed existing IAM policies and roles.

### 2. API Management
- Inspected enabled Google Cloud APIs.
- Enabled the Secret Manager API.
- Validated API availability through the CLI.

### 3. Identity and Access Management
- Created a dedicated application service account.
- Configured resource-level IAM permissions.
- Assigned the Secret Manager Secret Accessor role.
- Validated secret retrieval through service account impersonation without creating persistent service account keys.

### 4. Secret Management and Governance
- Created a secret containing simulated database credentials.
- Investigated organization policy restrictions.
- Resolved a resource location constraint.
- Configured user-managed replication in us-east1.
- Reviewed resource hierarchy and labeling.

### 5. Monitoring and Auditing
- Investigated administrative activity using Cloud Audit Logs.
- Filtered Secret Manager audit events.
- Retrieved audit records through the Google Cloud CLI.
- Explored Cloud Monitoring capabilities.

## Security Design

- Least-privilege access
- Resource-level IAM bindings
- Dedicated workload identities
- Keyless service account impersonation
- Organization policy compliance
- Regional secret replication
- Administrative auditability


## Implementation Evidence

### API Enablement
![API Enablement](screenshots/05-api-enablement-validation.png)

### Organization Policy Compliance
![Policy Resolution](screenshots/07d-secret-replication-resolution.png)

### Least-Privilege IAM Configuration
![IAM Binding](screenshots/08-least-privilege-iam-binding.png)

### Service Account Access Validation
![Authorized Access](screenshots/09-authorized-secret-access.png)

### Security Auditing
![Audit Logs](screenshots/14-secret-manager-audit-logs.png)

Additional implementation evidence is available in the
[screenshots directory](screenshots/).


## Troubleshooting

During implementation, automatic secret replication was rejected by an enforced organization policy.

The effective resource location policy was inspected to identify permitted regions. The secret was successfully created using user-managed replication in us-east1.

Additional troubleshooting documentation is available in the docs directory.

## AWS and Google Cloud Comparison

| Google Cloud | AWS Equivalent |
|---|---|
| Service Accounts | IAM Roles |
| Secret Manager | AWS Secrets Manager |
| Organization Policy | AWS Organizations SCPs (similar governance purpose) |
| Cloud Audit Logs | AWS CloudTrail |
| Cloud Monitoring | Amazon CloudWatch |
| Cloud Shell | AWS CloudShell |
| Resource Labels | Resource Tags |


## Deployment Instructions

### Prerequisites

- Google Cloud CLI installed
- Authenticated Google Cloud account
- Active Google Cloud project
- Appropriate IAM permissions
- Service account impersonation authorization

### Clone the Repository

    git clone https://github.com/auedmondson/gcp-identity-access-management.git
    cd gcp-identity-access-management

### Configure the Environment

    source scripts/01-environment-setup.sh YOUR_PROJECT_ID

### Deploy and Validate

    bash scripts/02-api-management.sh
    bash scripts/03-service-account-setup.sh
    bash scripts/04-secret-management.sh
    bash scripts/05-access-validation.sh
    bash scripts/06-governance.sh
    bash scripts/07-audit-logging.sh

The authenticated principal must have permission to
impersonate the dedicated service account before
executing the access validation script.

The configured region must also comply with the
effective organization resource location policy.

### Resource Cleanup

    bash scripts/08-cleanup.sh

Review the displayed resource information before
confirming deletion.

### Testing Status

The core architecture was validated through manual
implementation. The reusable scripts are provided
as reference automation and have not been tested
as a complete deployment sequence.

## Repository Structure

- architecture/ - Solution architecture diagram
- screenshots/ - Implementation and validation evidence
- scripts/ - Reusable Google Cloud CLI commands
- docs/ - Troubleshooting and implementation limitations

## Environment and Limitations

This project was implemented in a temporary Pluralsight Google Cloud sandbox using simulated credentials.

Billing and quota configuration were excluded due to sandbox access restrictions. No production application or database was deployed.

## Author

**Autumn Edmondson | Data Solutions Architect**

Focused on multi-cloud architecture, cloud security,
data solutions, and enterprise automation.
