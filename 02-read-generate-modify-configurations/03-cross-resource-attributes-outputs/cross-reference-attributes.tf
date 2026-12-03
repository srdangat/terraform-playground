provider "aws" {
  region = "us-east-1"
}

# Create an Elastic IP resource
resource "aws_eip" "eip" {
  domain = "vpc"
}

# Create a Security Group resource
resource "aws_security_group" "web_sg" {
  name = "attributes-sg"
}

# Cross-reference the Security Group ID and Elastic IP public IP
resource "aws_vpc_security_group_ingress_rule" "allow_ipv4" {
  security_group_id = aws_security_group.web_sg.id  # Reference the ID attribute of Security Group
  cidr_ipv4         = "${aws_eip.eip.public_ip}/32" # Reference the public_ip attribute of Elastic IP
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}