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

module "ec2" {
  source = "../../modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  environment   = var.environment
  project_name  = "terraform-multi-environment"
}

moved {
  from = aws_instance.dev_server
  to   = module.ec2.aws_instance.server
}