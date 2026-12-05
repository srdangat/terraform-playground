provider "aws" {
  region = "us-east-1"
}

variable "iam-users" {
  type    = list(any)
  default = ["sanket", "pratik", "bob", "alice"]
}

resource "aws_iam_user" "users" {
  name  = var.iam-users[count.index]
  count = 4
}