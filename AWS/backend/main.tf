terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }
 backend "s3" {
   bucket = "tfdemo-2d6f03d19f020d"
   key = "terraform.tfstate"
   region = "ap-south-1"
 }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "myserver" {
  ami = "ami-0c7632fb77f35db43"
  instance_type = "t3.small"

  tags = {
    Name = "terraformserver"
  }
}
