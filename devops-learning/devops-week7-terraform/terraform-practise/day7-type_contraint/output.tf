# Security Group outputs
output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.web_sg.id
}

output "security_group_name" {
  description = "Name of the web security group"
  value       = aws_security_group.web_sg.name
}

# EC2 Instance outputs (Uses [*] because 'count' is used in main.tf)
output "instance_ids" {
  description = "IDs of the EC2 instances"
  value       = aws_instance.web_server[*].id
}

output "instance_public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value       = aws_instance.web_server[*].public_ip
}

output "instance_private_ips" {
  description = "Private IP addresses of the EC2 instances"
  value       = aws_instance.web_server[*].private_ip
}

output "instance_type" {
  description = "Instance type of the EC2 instances"
  value       = var.instance_type
}

# Outputs demonstrating type usage
output "storage_info" {
  description = "Storage information from number type variable"
  value = {
    disk_size_gb = var.storage_size
    disk_size_mb = var.storage_size * 1024
    type         = "number"
  }
}

output "monitoring_policy" {
  description = "Monitoring status from boolean type variable"
  value = {
    monitoring_enabled = var.enable_monitoring
    status_text        = var.enable_monitoring ? "Detailed monitoring enabled" : "Basic monitoring only"
    type               = "bool"
  }
}

output "availability_zones_info" {
  description = "Availability zones from set/list type variable"
  value = {
    zones      = var.availability_zones
    zone_count = length(var.availability_zones)
    primary    = tolist(var.availability_zones)[0]
    type       = "set(string)"
  }
}

output "tags_info" {
  description = "Tags from map type variable"
  value = {
    tags       = var.instance_tags
    tag_count  = length(keys(var.instance_tags))
    tag_keys   = keys(var.instance_tags)
    tag_values = values(var.instance_tags)
    type       = "map(string)"
  }
}

output "allowed_cidrs_info" {
  description = "Allowed CIDR blocks from list type variable"
  value = {
    allowed_cidrs = var.allowed_cidr_blocks
    count         = length(var.allowed_cidr_blocks)
    primary       = var.allowed_cidr_blocks[0]
    type          = "list(string)"
  }
}

output "server_configuration" {
  description = "Server configuration from object type variable"
  value = {
    config      = var.server_config
    server_name = var.server_config.name
    type        = "object"
  }
  sensitive = false
}

output "network_configuration" {
  description = "Network configuration from tuple type variable"
  value = {
    config    = var.network_config
    http_port = var.network_config[2]
    type      = "tuple"
  }
}
