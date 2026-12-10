/*
Terraform graph refers to a visual representation of the dependency relationship between resources defined in your terrafom configuration
*/

provider "aws" {
  region = "us-east-1"
}

resource "aws_eip" "lb" {
  domain = "vpc"
}

resource "aws_security_group" "example" {
  name = "example-sg"
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.example.id
  cidr_ipv4         = "${aws_eip.lb.public_ip}/32"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_instance" "web" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t2.micro"
}