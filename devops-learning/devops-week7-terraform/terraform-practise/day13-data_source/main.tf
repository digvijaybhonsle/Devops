variable "vpc_id" {}

data "aws_vpc" "selected" {
  default = true
}

data aws_subnet "shared" {
    id = "subnet-0f9a595a0ca8e325c"
    vpc_id = data.aws_vpc.selected.id
}

data aws_ami "linux_ubuntu" {
    most_recent = true
    owners = ["099720109477"]
    #filtering on the basis of name
    filter {
    name = "name"
      values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
    }
    #filtering on the basis of vir-type
    filter {
      name = "virtualization-type"
      values = ["hvm"]
    }
}

resource "aws_instance" "example" {
    ami = data.aws_ami.linux_ubuntu.id
    instance_type = "t3.micro"
    subnet_id = data.aws_subnet.shared.id
    tags = {
        Name = "day13-instance"
    }
}