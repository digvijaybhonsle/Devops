terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "demo-api"
}

data "local_file" "existing_config" {
  filename = "${path.module}/existing.txt"
}

resource "local_file" "hello" {
  filename = "${path.module}/${var.app_name}.txt"

  content = <<-EOT
  Application: ${var.app_name}
  Environment: ${var.environment}
  EOT
}
