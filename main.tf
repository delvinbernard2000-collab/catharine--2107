terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    
  }
}

provider "aws" {
  region = "ap-south-1c"
}

resource "aws_vpc" "Cathirine" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "Delvin_Vp"
  }
}
resource "aws_subnet" "catsub" {
  vpc_id     = aws_vpc.Cathirine.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Del_cat"
  }
}
Delvin is new to AWS Devops
Delvin add