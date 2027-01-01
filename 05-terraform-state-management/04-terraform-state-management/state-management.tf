terraform {
  backend "s3" {
    bucket       = "srdangat-terraform-004"
    key          = "terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

resource "aws_iam_user" "dev" {
  name = "bob"
}

resource "aws_security_group" "sg" {
  name = "terraform-sg"
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "10.0.0.0/8"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "10.0.0.0/8"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}