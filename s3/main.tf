terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
  access_key= var.access_key
  secret_key= var.secret_key
}

resource "aws_s3_bucket" "demo" {
  bucket = "mybucketdemo-abhinav"
  acl = "private"
  tags = {
    Name = "My bucket"
    Environment = "prod"
  }
}

resource "aws_instance" "demo-instance" {
  ami = "ami-02d26659fd82cf299"
  instance_type = "t3.micro"
  tags = {
    "demo" = var.num_var
  }
  key_name = "course"
}