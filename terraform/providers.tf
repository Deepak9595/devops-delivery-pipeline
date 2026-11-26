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
  backend "s3" {
    bucket       = "iac-tfstate-466558794872"
    key          = "iac-project/terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region
}
