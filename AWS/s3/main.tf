terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "random_id" "random" {
  byte_length = 7
}

resource "aws_s3_bucket" "tfdemo" {
  bucket = "tfdemo-${random_id.random.hex}"
}

resource "aws_s3_object" "textupload" {
  bucket = aws_s3_bucket.tfdemo.bucket
  source = "./demo.txt"
  key = "uploaded.txt"
}

