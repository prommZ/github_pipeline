terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.37.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "training_ec2" {
  ami           = "ami-0b0b78dcacbab728f"
  instance_type = "t3.micro"

  tags = {
    Name        = "training-ec2"
    Environment = "dev"
  }
}
