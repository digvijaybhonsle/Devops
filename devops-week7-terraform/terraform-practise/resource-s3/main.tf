terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "my_bucket_1" {
  bucket = "gouravbucket-2026-dev-01"

  tags = {
    Name        = "My bucket_1"
    Environment = "Dev"
  }
}


