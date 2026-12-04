provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myec2" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = var.instance_type
}

/*
Variable Precedence
- Terraform loads variable in the following order,with later sources taking precedence over earlier ones:
1. Environment variables
2. The terraform.tfvars file, if present
3. The terraform.tfvars.json file, if present
4. Any *.auto.tfvars or *.auto.tfvars.json files, processed in lexical order of their filenames
5. Any -var and -var-file options on the command line
*/