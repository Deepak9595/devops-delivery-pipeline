terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Day 4: remove the leading # from the next 6 lines, set your bucket name,
  # then run: terraform init -migrate-state
  # backend "s3" {
  #   bucket       = "YOUR-UNIQUE-BUCKET-NAME"
  #   key          = "iac-project/terraform.tfstate"
  #   region       = "us-east-1"
  #   use_lockfile = true
  # }
}

provider "aws" {
  region = var.aws_region
}
