provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web" {
  ami           = var.ami
  instance_type = "t2.micro"
}

/*
1. If the filename is terraform.tfvars, Terraform automatically loads the variable values.
2. If the filename is different (e.g., dev.tfvars), specify it using the -var-file flag during plan/apply.
*/