terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "training" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "affan-cicd-vpc"
    Environment = "training"
  }
}

resource "aws_subnet" "training" {
  vpc_id                  = aws_vpc.training.id
  cidr_block              = "10.20.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "affan-cicd-subnet"
    Environment = "training"
  }
}

resource "aws_security_group" "training" {
  name        = "affan-cicd-sg"
  description = "CICD training security group"
  vpc_id      = aws_vpc.training.id

  tags = {
    Name        = "affan-cicd-sg"
    Environment = "training"
  }
}
