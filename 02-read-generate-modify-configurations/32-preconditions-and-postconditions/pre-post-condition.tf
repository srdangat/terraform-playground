/*
Terraform preconditions are custom conditions that are checked BEFORE evaluating the object they are associated with.
example: Launch EC2 instance only if it is part of free tier

Terraform postconditions are custom conditions that are checked AFTER evaluatikng the object they are associated with.
example: If the EC2 instance has a public IP address or not.
- If the EBS volume,the disk storage associated with EC2 instance, is it encrypted or not?
*/

provider "aws" {
  region = "us-east-1"
}

variable "instance_type" {}

data "aws_ec2_instance_type" "example" {
  instance_type = var.instance_type
}

resource "aws_instance" "example" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = var.instance_type

  lifecycle {
    precondition {
      condition     = data.aws_ec2_instance_type.example.free_tier_eligible
      error_message = "Only Launch Free Tier Eligible EC2"
    }

    postcondition {
      condition     = self.public_ip != ""
      error_message = "EC2 must have Public IP address"
    }
  }
}