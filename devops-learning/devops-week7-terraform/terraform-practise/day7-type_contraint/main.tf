data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's official AWS account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  count = var.instance_count

  monitoring                  = var.enable_monitoring
  associate_public_ip_address = var.associate_public_ip

  availability_zone      = tolist(var.availability_zones)[0]
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = var.instance_tags

  root_block_device {
    volume_size = var.storage_size
    volume_type = "gp3"
  }
}

resource "aws_security_group" "web_sg" {
  # String type: Name and description
  name        = "${var.server_config.name}-sg" # Object type usage
  description = "Security group for web server"

  # HTTP access using tuple type (port number from network_config[2])
  ingress {
    from_port   = var.network_config[2] # Tuple type: third element (number)
    to_port     = var.network_config[2] # Tuple type: third element (number)
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks # List type
  }

  # SSH access  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks # List type
  }

  # Outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Map type: Tags
  tags = var.instance_tags
}