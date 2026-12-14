terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Credentials come from the environment (the pipeline assumes an AWS role over
# GitHub OIDC; locally, AWS_* variables or a profile).
provider "aws" {
  region = var.aws_region
  # Refuses to touch any other account: dev settings can never land on prod.
  allowed_account_ids = [var.aws_account_id]
}
