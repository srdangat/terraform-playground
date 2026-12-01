provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myec2" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t2.micro"
  tags = {
    Name = "my-ec2"
  }
}