terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
    iam = "http://localhost:4566"
    sts = "http://localhost:4566"
  }
}

resource "aws_instance" "first" {
  ami           = "ami-ubuntu2404-amd64"
  instance_type = "t3.micro"

  tags = {
    Name = "my-first-terraform-ec2"
  }
}

output "instance_id" {
  value = aws_instance.first.id
}
