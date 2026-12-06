/*
Local values are similar to variables that it allows you to store data centrally and that can be ref in multiple parts of configuration
*/

provider "aws" {
  region = "us-east-1"
}

variable "tags" {
  type = map(any)
  default = {
    Team = "security-team"
  }
}

locals {
  default = {
    Team         = "security-teams"
    CreationDate = "date-${formatdate("DD MMM YYYY hh:mm: ZZZ", timestamp())}"
  }
}

resource "aws_security_group" "sg_01" {
  name = "app-sg"
  # tags = var.tags
  tags = local.default
}

resource "aws_security_group" "sg_02" {
  name = "db-sg"
  # tags = var.tags
  tags = local.default
}