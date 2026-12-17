# Terraform Network Module

## Architecture

The network module defines:

- One VPC: `10.0.0.0/16`
- Two public subnets across two Availability Zones
- Two private subnets across two Availability Zones
- One Internet Gateway
- Public route table with an Internet Gateway default route
- Private route table
- Optional single NAT Gateway and Elastic IP
- Separate public and private Network ACLs with explicit ingress and egress rules

## Cost and safety

- NAT Gateway is disabled by default.
- Enabling NAT Gateway creates billable AWS resources.
- No AWS resources are created by formatting, initialization, or validation.
- Do not run `terraform apply` until AWS Organization restrictions and costs are reviewed.

## Availability Zone note

The default AZ names are placeholders and have not been verified.
The AWS account currently has an explicit Service Control Policy denial
for `ec2:DescribeAvailabilityZones` and `ec2:DescribeVpcs`.
Confirm the allowed AZs with the AWS Organization administrator before deployment.

## Local validation

```bash
cd Terraform
terraform fmt -recursive
terraform init -backend=false
terraform validate
```

## Current AWS restriction

The configured IAM principal is blocked by an AWS Organizations
Service Control Policy from describing Availability Zones and VPCs.
This must be resolved by the organization administrator before deployment.


## Network ACL rules

- Public inbound: HTTP (80), HTTPS (443), and ephemeral TCP ports (1024-65535).
- Public outbound: all traffic.
- Private inbound: traffic from the VPC CIDR and ephemeral TCP ports for return traffic.
- Private outbound: all traffic.
- Network ACLs are stateless. Security Groups should also be configured on workloads.
- SSH is not opened to the internet by these ACL rules.
- Public inbound also allows UDP ephemeral ports (1024-65535) for response traffic.
- Private inbound also allows UDP ephemeral ports (1024-65535) for response traffic.
## Jenkins administrator access

- SSH (22) and Jenkins UI (8080) are allowed only from `admin_cidr`.
- The Jenkins Security Group applies the same source restriction.
- Replace the example CIDR with your trusted public IPv4 CIDR before deployment.
- Never expose SSH or Jenkins UI to `0.0.0.0/0`.
