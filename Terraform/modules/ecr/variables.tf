variable "project_name" {
  description = "Project name used as the ECR repository prefix"
  type        = string
}

variable "repositories" {
  description = "Application service repositories to create"
  type        = set(string)
}
