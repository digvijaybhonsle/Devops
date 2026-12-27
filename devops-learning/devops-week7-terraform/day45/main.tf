terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "application" {
  filename = "${path.module}/application.txt"
  content  = "Application: orders-api"
}

resource "local_file" "deployment" {
  filename = "${path.module}/deployment.txt"

  content = <<-EOT
  Deployment manifest
  Application file: ${local_file.application.filename}
  EOT
}

output "application_file" {
  value = local_file.application.filename
}

output "deployment_file" {
  value = local_file.deployment.filename
}
