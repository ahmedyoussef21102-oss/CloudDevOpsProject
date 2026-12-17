variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "clouddevops"
}

variable "availability_zones" {
  description = "Two Availability Zones. Confirm these with the account administrator."
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]

  validation {
    condition     = length(var.availability_zones) == 2
    error_message = "Exactly two Availability Zones must be provided."
  }
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]

  validation {
    condition     = length(var.public_subnet_cidrs) == length(var.availability_zones)
    error_message = "The number of public subnets must match the number of Availability Zones."
  }
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]

  validation {
    condition     = length(var.private_subnet_cidrs) == length(var.availability_zones)
    error_message = "The number of private subnets must match the number of Availability Zones."
  }
}

variable "enable_nat_gateway" {
  description = "Create one NAT Gateway (billable resource)"
  type        = bool
  default     = false
}

variable "ecr_repositories" {
  description = "Application services that need ECR repositories"
  type        = set(string)
  default     = ["auth-service", "roadmap-service", "frontend"]
}

variable "admin_cidr" {
  description = "Trusted administrator IPv4 CIDR for Jenkins access"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "admin_cidr must be a valid IPv4 CIDR block."
  }
}

variable "jenkins_ami_id" {
  description = "Verified Amazon Linux 2023 AMI ID for the selected AWS region"
  type        = string
}

variable "jenkins_instance_type" {
  description = "Jenkins EC2 instance type"
  type        = string
  default     = "t3.medium"
}
