terraform {
  required_version = ">=1.14.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.28.0"
    }
  }
  backend "s3" {
    bucket = "my-gitsecure-bucket"
    key = "serverless-pipeline/terraform.tfstate"
    region = "ap-south-1"
    use_lockfile = true
    encrypt = true
    
  }
}

provider "aws" {
  region = "ap-south-1"
}