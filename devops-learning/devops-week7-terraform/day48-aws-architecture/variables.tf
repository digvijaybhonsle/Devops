variable "aws_region" {
  description = "AWS deplyment region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "week7-terraform-lab"
}

variable "allowed_http_cidr" {
  description = "Public IP range allowed to access HTTP"
  type        = string
}
