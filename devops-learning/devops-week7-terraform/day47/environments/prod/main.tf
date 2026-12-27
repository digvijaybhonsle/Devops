terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

module "app_config" {
  source = "../../modules/app_config"

  app_name    = "orders-api"
  environment = "production"
  owner       = "platform-team"
}

output "generated_file" {
  value = module.app_config.file_path
}
