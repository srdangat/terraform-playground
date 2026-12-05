provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myec2" {
  ami           = var.types["us-east-1"]
  instance_type = var.list[0]
}

variable "list" {
  type    = list(any)
  default = ["m5.large", "m5.xlarge", "t2.medium"]
}

variable "types" {
  type = map(any)
  default = {
    us-east-1  = "ami-000d209a4fc9822c4"
    us-west-2  = "ami-06c835a3034dd8168"
    ap-south-1 = "ami-0717b6e82876e98bf"
  }
}