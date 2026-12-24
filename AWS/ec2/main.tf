terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_instance" "myserver" {
  ami = "ami-0c7632fb77f35db43"
  instance_type = "t3.small"

  tags = {
    Name = "terraformserver"
  }
}
