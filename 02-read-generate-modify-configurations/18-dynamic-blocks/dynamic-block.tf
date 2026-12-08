/*
A dynamic block allows you to generate nested block programmatically basde on variable(list or map), rather than writing them out manually
*/

provider "aws" {
  region = "us-east-1"
}

variable "sg_ports" {
  type    = list(number)
  default = ["22", "8080", "80", "3000", "9000"]
}

resource "aws_security_group" "demo_sg" {
  name = "example-sg"

  dynamic "ingress" {
    for_each = var.sg_ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
}