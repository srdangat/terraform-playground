provider "aws" {
  region = "us-east-1"
}

variable "iam_usernames" {
  type    = list(string)
  default = ["alice", "bob", "charlie"]
}

resource "aws_iam_user" "developers" {
  count = length(var.iam_usernames)
  name  = var.iam_usernames[count.index]
  path  = "/developers/"
}

output "developer_arns" {
  description = "List of ARNs for all created IAM users"
  value       = aws_iam_user.developers[*].arn
}

output "developer_names" {
  description = "List of names for all created IAM users"
  value       = aws_iam_user.developers[*].name
}

/*
Splat expression allows us to get list of all the attributes
*/