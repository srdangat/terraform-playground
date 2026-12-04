provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = var.instance_type
}

/*
1.Variable Defaults
2.Variable Definiton File(*.tfvars)
3.Environment Variables
4.Setting Variables in the command line

Variable Defaults:
- You can set a default value for a variable
- If there is no value supplied, the default value will be taken.
- variables.tf, variable "instance_type"{ default = "t2.micro"}

Variable Definiton File(*.tfvars)
- Variable values can be defined in *.tfvars file
- prod.tfvars: instance_type = "m5.large"

Environment Variables
- Terraform searches the environment of its own process of enviornment variables named TF_VAR_ followed by the name of decalred variable.
- linux: export TF_VAR_instance_type="t2.large"
- windows(poweshell): $env:TF_VAR_instance_type = "t2.large"
- windows(cmd): set TF_VAR_instance_type=t2.large

Setting variable in command line
- To specify individual variables on the command line
- Use the -var option when running the plan/Apply commands: terraform plan -var="instance_type=m5.large"
*/