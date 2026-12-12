/*
The zipmap function construct a map from list of keys and a corresponding list of values
*/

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

output "developer_names_arns" {
  description = "List of names and arns for all created IAM users"
  value       = zipmap(aws_iam_user.developers[*].name, aws_iam_user.developers[*].arn)
}