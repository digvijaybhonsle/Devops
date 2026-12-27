output "generated_file" {
  value = local_file.app_config.filename
}

output "application_environment" {
  value = var.environment
}

output "source_file_content" {
  value = data.local_file.source.content
}
