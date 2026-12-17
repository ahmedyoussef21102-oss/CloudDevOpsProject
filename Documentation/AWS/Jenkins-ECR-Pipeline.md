# Jenkins Pipeline: Build and Push to Amazon ECR

## Purpose

Build the three application Docker images and publish them to private
Amazon ECR repositories.

## Pipeline file

`Jenkins/pipelines/Jenkinsfile`

## Services and repositories

| Service | Build context | ECR repository |
|---|---|---|
| Auth | Application/source/auth-service | clouddevops/auth-service |
| Roadmap | Application/source/roadmap-service | clouddevops/roadmap-service |
| Frontend | Application/source/frontend | clouddevops/frontend |

## Pipeline stages

1. Checkout the source repository.
2. Generate a unique image tag from the Jenkins build number and Git commit.
3. Detect the AWS account using the EC2 instance role.
4. Authenticate Docker to Amazon ECR.
5. Build and push all three images.
6. Attempt local image cleanup in the post action.

## AWS authentication and permissions

The Jenkins EC2 instance uses its attached IAM instance profile.
No AWS access keys are stored in Jenkins or in the repository.

The instance role requires ECR authorization-token access and
repository-scoped image upload permissions.

## Important: immutable image tags

ECR repositories use immutable tags. The pipeline therefore generates
a unique tag for each build:

`BUILD_NUMBER-GIT_COMMIT`

It intentionally does not push a reusable `latest` tag.

## Jenkins setup requirements

- Jenkins installed and running.
- Docker installed and Jenkins user permitted to access Docker.
- AWS CLI v2 installed.
- EC2 instance profile attached with the required ECR permissions.
- Jenkins job configured as Pipeline from SCM, pointing to:
  `Jenkins/pipelines/Jenkinsfile`.
- AWS region configured as `ap-south-1`.

## Local validation

The installation shell script can be checked using:

`bash -n Terraform/modules/server/jenkins-install.sh`

The Jenkinsfile requires Jenkins Pipeline validation or an actual Jenkins run.

## Deployment status

Pipeline configuration is created locally.
It has not been executed against AWS.

AWS infrastructure deployment and pipeline execution remain pending
resolution of the account's organization-level SCP restrictions,
infrastructure review, and cost approval.
