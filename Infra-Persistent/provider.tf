terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    random = {
      source = "hashicorp/random"
    }
  }


}

provider "aws" {
  region  = var.aws_region
  profile = "Ravi"
}