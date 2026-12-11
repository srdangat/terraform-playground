/*
Resource targeting in terraform allows you to apply changes to a specific subset of resources rather than
applying changes to your entire infra.
You can use Terraform's -target option to target specific resources, modules as part of operation.

terraform plan -target=local_file.foo"/ -target local_file.foo
terraform apply -target local_file.foo
*/

provider "aws" {
  region = "us-east-1"
}

resource "aws_iam_user" "user" {
  name = "sanketd"
}

resource "aws_security_group" "sg_01" {
  name = "example-terraform"
}

resource "local_file" "foo" {
  content  = "foo!"
  filename = "${path.module}/foo.txt"
}