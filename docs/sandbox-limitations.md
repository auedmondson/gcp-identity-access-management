
# Environment and Implementation Limitations

## Environment

This project was implemented using a temporary
Pluralsight Google Cloud sandbox.

The environment provided access to Google Cloud
services for hands-on configuration, security
validation, and administrative operations.

## Environmental Constraints

| Constraint | Impact |
|---|---|
| Temporary project | Resources are not intended for persistent deployment |
| Restricted billing access | Billing configuration and budgets were excluded |
| Managed organization policies | Resource locations were restricted |
| Preconfigured IAM permissions | Administrative capabilities depended on sandbox permissions |
| Temporary credentials | Authentication was limited to the sandbox session |

## Implementation Scope

The project demonstrates:

- Google Cloud environment configuration
- API management
- Dedicated service account creation
- Resource-level IAM permissions
- Secret Manager deployment
- Service account impersonation
- Organization policy compliance
- Administrative audit logging

## Validation and Testing

The core architecture was implemented manually
through Google Cloud Console and Cloud Shell.

Implementation screenshots provide evidence of
individual configuration and validation activities.

The reusable Bash scripts were subsequently developed
from the manual implementation. They have not been
executed together as an end-to-end deployment.

## Deployment Prerequisites

Independent deployment requires:

- An active Google Cloud project
- Google Cloud CLI authentication
- Appropriate administrative permissions
- Service account impersonation permissions
- Access to required Google Cloud APIs
- An organization-policy-compliant resource location

## Production Considerations

A production implementation would additionally evaluate:

- Automated secret rotation
- Infrastructure as Code
- Continuous integration and deployment
- Data Access audit logging
- Monitoring and alerting policies
- Budget management
- Disaster recovery requirements

These capabilities are potential extensions and were
not implemented as part of this project.
