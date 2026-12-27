terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "app_config" {
  filename = "${path.module}/${var.app_name}.txt"

  content = <<-EOT
  Application=${var.app_name}
  Environment=${var.environment}
  Owner=${var.owner}
  EOT
}

data "local_file" "source" {
  filename = "${path.module}/existing.txt"
}
