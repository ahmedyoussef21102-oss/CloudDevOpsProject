# Terraform Jenkins Server Module

## Architecture
- Jenkins EC2 instance in the first public subnet.
- Amazon Linux 2023 AMI supplied through `jenkins_ami_id`.
- Default instance type: `t3.medium`.
- Encrypted 20 GB gp3 root volume.
- Public IP association enabled.
- IMDSv2 required.
- Java 21 Amazon Corretto and Jenkins installed through EC2 user data.
- Docker Engine installed and enabled at boot.
- Jenkins user added to the Docker group for container image builds.
## Security
- SSH (22) restricted to `admin_cidr`.
- Jenkins UI (8080) restricted to `admin_cidr`.
- Security Group outbound traffic allowed.
- Jenkins EC2 IAM role and instance profile.
- ECR permissions scoped to project repositories.
- `ecr:GetAuthorizationToken` uses Resource `*`.

## Required configuration
- `jenkins_ami_id`: verified Amazon Linux 2023 AMI ID for the selected region.
- `admin_cidr`: trusted administrator public IPv4 CIDR, preferably `/32`.
- `jenkins_instance_type`: defaults to `t3.medium`.

All example values are placeholders and must be replaced before deployment.

## Cost and deployment status
- EC2, EBS, and public IPv4 may incur charges.
- No AWS resources have been deployed.
- Deployment is pending AWS Organization SCP permissions and cost review.

## Local validation
Run `terraform fmt -recursive`, `terraform init -backend=false`, and `terraform validate` from the Terraform directory.
