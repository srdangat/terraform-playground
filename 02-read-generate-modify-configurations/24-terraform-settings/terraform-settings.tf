/*
Provider block to define various aspects of the providr,like region,credentials and so on
*/

terraform {
  required_version = ">=1.12.2"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~>6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "sg_01" {
  name = "app_firewall"
}

/*
Terraform settings are used to configure project-specific Terraform behaviors,such as
requiring a mininum Terraform version to apply to your configuration
Terraform settings are gathered together into Terraform block:
terraform{
    setting-1
    setting-2
}
*/