/*
If resource block includes a for_each meta arguments whose value is a map or a set of strings,
Terraform creates one instance for each member of that map or set
In blocks, where for_each is set, an additional each object is available
each.key: The map key (or set member) corresponding to this instance
each.value: The map value corresponding to this instance
*/

provider "aws" {
  region = "us-east-1"
}

variable "user_names" {
  type    = set(string)
  default = ["alice", "bob"]
}

resource "aws_iam_user" "users" {
  for_each = var.user_names
  name     = each.value
}

variable "ingress_rules" {
  type = map(object({
    port        = number
    protocol    = string
    cidr_ipv4   = string
    description = string
  }))
  default = {
    "http" = {
      port        = 80
      protocol    = "tcp"
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow HTTP from anywhere"
    }
    "https" = {
      port        = 443
      protocol    = "tcp"
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow HTTPS from anywhere"
    }
    "ssh" = {
      port        = 22
      protocol    = "tcp"
      cidr_ipv4   = "10.0.0.0/8"
      description = "Allow SSH from internal network"
    }
  }
}

resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Managed by Terraform"
}

resource "aws_vpc_security_group_ingress_rule" "rules" {
  for_each = var.ingress_rules

  security_group_id = aws_security_group.web_sg.id
  from_port         = each.value.port
  to_port           = each.value.port
  ip_protocol       = each.value.protocol
  cidr_ipv4         = each.value.cidr_ipv4
  description       = each.value.description
}
