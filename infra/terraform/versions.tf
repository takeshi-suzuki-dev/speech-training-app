terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # State is local for now (see README.md). Move to S3 when more than one
  # person or a CI job runs Terraform.
}

provider "aws" {
  region = "ap-northeast-1"
}
