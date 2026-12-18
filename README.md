# CloudDevOpsProject

End-to-End Cloud DevOps Project built as part of the iVolve training tasks.

## Project Overview

The project aims to build and deploy a microservices application through
a complete Cloud DevOps workflow, from local containerization to AWS,
Kubernetes, CI/CD, and GitOps.

## Application Architecture

The application contains:

| Component | Technology | Responsibility |
|---|---|---|
| Frontend | Node.js, Express, EJS | Web interface |
| Auth Service | Python, Flask | Registration and authentication |
| Roadmap Service | Java, Spring Boot | DevOps roadmap API |
| Database | MySQL 8.0 | User data persistence |

## Repository Structure

```text
CloudDevOpsProject/
├── Ansible/
├── Application/
│   └── source/
├── ArgoCD/
├── Docker/
├── Documentation/
├── Jenkins/
├── Kubernetes/
├── Terraform/
└── README.md
```

## Completed: Docker Compose

The application has been built and deployed locally using Docker Compose.

- Four containers are running.
- MySQL health check passed.
- Frontend returned HTTP 200.
- Auth health endpoint returned HTTP 200.
- Auth confirmed its database connection.
- Roadmap API returned HTTP 200.
- Host endpoint checks passed: Auth (5001), Roadmap (18081), and Frontend (3000), all returned HTTP 200.
- Inter-service communication was verified over the Docker network.

See [Docker Compose Documentation](Documentation/Docker-Compose.md).

## Planned Project Phases

1. Docker and Docker Compose.
2. AWS infrastructure using Terraform:
   VPC, subnets, EC2, EKS, ECR, S3, and IAM.
3. Jenkins configuration using Ansible.
4. CI/CD pipelines using Jenkins.
5. Kubernetes application deployment.
6. GitOps deployment using ArgoCD.
7. Final project documentation.

## Security

- Do not commit real passwords, access keys, private keys,
  `.env` files, or Terraform state files.
- Use AWS IAM roles and least-privilege permissions.
- Review AWS costs before provisioning paid resources.

## Completed: Terraform ECR Module (Configuration)

- Created private ECR repositories for Auth Service, Roadmap Service, and Frontend.
- Enabled AES256 encryption and image scanning on push.
- Configured immutable image tags.
- Added lifecycle policies for image retention.
- Added repository URLs and ARNs as Terraform outputs.
- Terraform initialization and validation passed locally.
- AWS deployment is pending account permissions and cost review.

Documentation: [Terraform ECR Module](Documentation/AWS/Terraform-ECR.md)

## Completed: Terraform Jenkins Server Module (Configuration)

- Jenkins EC2 instance in the public subnet.
- Security Group restricts SSH (22) and Jenkins UI (8080) to the administrator CIDR.
- EC2 IAM role and instance profile with ECR permissions.
- EC2 user data installs Java 21 and Jenkins.
- Encrypted 20 GB gp3 root volume.
- IMDSv2 required.
- Terraform initialization and validation passed locally.
- No AWS resources deployed; SCP permissions and cost review remain pending.

Documentation: [Terraform Jenkins Server Module](Documentation/AWS/Terraform-Server.md)

## Completed: Ansible Jenkins Configuration

- Created Ansible configuration and Jenkins inventory template.
- Created a reusable Jenkins role.
- Added tasks to manage Java, Jenkins, Docker, services, and Docker group membership.
- Added a playbook to configure the Jenkins EC2 server.
- Added Ansible documentation.
- Local syntax validation is performed without connecting to AWS.
- Execution against EC2 is pending infrastructure provisioning and access.

Documentation: [Ansible Jenkins Configuration](Documentation/AWS/Ansible-Jenkins.md)

## Completed: Jenkins ECR Build Pipeline (Configuration)

- Added a Jenkins declarative pipeline for the Auth, Roadmap, and Frontend services.
- Added Docker image build and push stages for the three private ECR repositories.
- Uses the EC2 instance profile for AWS authentication; no static AWS keys are stored.
- Generates unique image tags because ECR repositories are immutable.
- Attempts local image cleanup after each pipeline run.
- Updated Jenkins EC2 user data to install AWS CLI v2.
- Added pipeline documentation.

The pipeline has not been executed against AWS. Infrastructure deployment,
organization SCP restrictions, and cost review remain pending.

Documentation: [Jenkins ECR Pipeline](Documentation/AWS/Jenkins-ECR-Pipeline.md)

## Kubernetes Manifests

- Added Kubernetes namespace, ConfigMap, and application Secrets configuration.
- Added MySQL Deployment, Service, and PersistentVolumeClaim.
- Added Deployments and ClusterIP Services for all application components.
- Added Kustomize configuration for rendering the manifests.
- See [Kubernetes Manifests Documentation](Documentation/Kubernetes-Manifests.md).

The manifests have passed local Kustomize validation. They have not yet
been deployed to a Kubernetes cluster. ECR image placeholders and private
Secret values must be configured before deployment.

## ArgoCD GitOps

ArgoCD synchronizes Kubernetes manifests from Git automatically.

- Application: `ArgoCD/application.yaml`
- Documentation: `Documentation/ArgoCD-GitOps.md`
- Source: `Kubernetes/`
- Namespace: `ivolve`
- Automated sync, self-heal, and prune are enabled.

Install ArgoCD and connect the cluster before applying:

```bash
kubectl apply -f ArgoCD/application.yaml
kubectl get applications -n argocd
```

Actual synchronization requires an installed ArgoCD instance and a running Kubernetes cluster.
