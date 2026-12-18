# Jenkins Shared Library and CI/CD Pipeline

## Global Library Configuration
Configure a Global Pipeline Library in Jenkins:

- Name: clouddevops-shared
- Default version: main
- Repository: https://github.com/ahmedyoussef21102-oss/CloudDevOpsProject.git
- Retrieval: Modern SCM / Git
- Library path: Jenkins

Configure the Pipeline script path:
Jenkins/pipelines/Jenkinsfile

## Required Jenkins Agent Tools
- AWS CLI
- Docker CLI and Docker daemon access
- Trivy
- Git

The Jenkins agent AWS identity needs permission to authenticate to ECR and push to the three project repositories.

## GitHub Credentials
Create a Jenkins Username with password credential:

- ID: github-clouddevops
- Username: GitHub username
- Password: GitHub Personal Access Token with repository content write access

Never commit the token to this repository.

## Pipeline Stages
1. Checkout source code.
2. Authenticate to Amazon ECR.
3. Build auth-service, roadmap-service, and frontend images.
4. Scan images with Trivy; HIGH and CRITICAL findings fail the pipeline.
5. Push images to ECR and remove local images.
6. Update Kubernetes Deployment image references.
7. Commit and push manifest changes to main.

The manifest commit uses [skip ci] to avoid triggering another build.

## Validation and Deployment Status
The Jenkinsfile and Shared Library have been reviewed locally.
The pipeline has not been executed against Jenkins or AWS.

Execution requires the Global Pipeline Library configuration, GitHub credentials, AWS permissions, ECR repositories, and the required agent tools.
