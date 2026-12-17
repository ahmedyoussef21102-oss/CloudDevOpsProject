# Terraform ECR Module

## Repositories
- clouddevops/auth-service
- clouddevops/roadmap-service
- clouddevops/frontend

## Security
- AES256 encryption at rest.
- Image scanning on push.
- Immutable image tags.
- Force deletion disabled.

## Lifecycle Policies
- Untagged images expire after 14 days.
- Keep the latest 10 tagged images.

## Validation
- Terraform init -backend=false: Passed.
- Terraform validate: Passed.
- No AWS resources have been deployed.

## Deployment Status
AWS deployment is pending resolution of the Organizations SCP restrictions and cost review.

## CI/CD Tagging
Use unique image tags, such as the Git commit SHA, because repository tags are immutable.
