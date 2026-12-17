variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the Jenkins security group"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for the Jenkins instance"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for Jenkins"
  type        = string
  default     = "t3.medium"
}

variable "admin_cidr" {
  description = "Trusted administrator CIDR allowed to access SSH and Jenkins"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "admin_cidr must be a valid IPv4 CIDR block."
  }
}

variable "ecr_repository_arns" {
  description = "ECR repository ARNs Jenkins can access"
  type        = list(string)
}
