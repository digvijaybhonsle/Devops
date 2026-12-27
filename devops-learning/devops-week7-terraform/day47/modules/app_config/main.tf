resource "local_file" "application" {
  filename = "${path.root}/${var.environment}-${var.app_name}.txt"

  content = <<-EOT
  Application=${var.app_name}
  Environment=${var.environment}
  Owner=${var.owner}
  EOT
}
