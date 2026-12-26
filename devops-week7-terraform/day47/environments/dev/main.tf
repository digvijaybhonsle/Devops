terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "app_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "owner" {
  type = string
}

module "app_config" {
  source = "../../modules/app_config"

  app_name    = var.app_name
  environment = var.environment
  owner       = var.owner
}

output "generated_file" {
  value = module.app_config.file_path
}
