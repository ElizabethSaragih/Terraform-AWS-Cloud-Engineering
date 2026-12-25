terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "CHANGE-ME-tfstate"
    key = "reference-architecture/prod.tfstate"
    region = "ap-southeast-2"
    use_lockfile = true
  }
}
