output "vpc_id" {
  description = "ID of the project VPC"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of private subnets"
  value       = module.network.private_subnet_ids
}

output "nat_gateway_ids" {
  description = "NAT Gateway IDs, if enabled"
  value       = module.network.nat_gateway_ids
}


output "public_network_acl_id" {
  description = "ID of the public Network ACL"
  value       = module.network.public_network_acl_id
}

output "private_network_acl_id" {
  description = "ID of the private Network ACL"
  value       = module.network.private_network_acl_id
}

output "ecr_repository_urls" {
  description = "ECR repository URLs for application services"
  value       = module.ecr.repository_urls
}

output "ecr_repository_arns" {
  description = "ECR repository ARNs for application services"
  value       = module.ecr.repository_arns
}

output "jenkins_instance_id" {
  description = "Jenkins EC2 instance ID"
  value       = module.server.instance_id
}

output "jenkins_public_ip" {
  description = "Jenkins EC2 public IP address"
  value       = module.server.public_ip
}
