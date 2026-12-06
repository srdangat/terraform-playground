/*
Conditional expressions in terraform allow you to choose between two local values based on condition
syntax: condition ? true_val : false_val
*/

provider "aws" {
  region = "us-east-1"
}

variable "environment" {
  #   default = "development"
  #   default = "production"
  #   default = "production"
  #   default = "development"
  #   default = " "
  default = "production"
}

variable "region" {
  #   default = "us-east-1"
  default = "ap-south-1"
}

resource "aws_instance" "myec2" {
  ami = "ami-000d209a4fc9822c4"
  #   instance_type = var.environment == "development" ? "t2.micro" : "m5.large"
  #   instance_type = var.environment == "development" ? "t2.micro" : "m5.large"
  #   instance_type = var.environment != "development" ? "t2.micro" : "m5.large"
  #   instance_type = var.environment == " " ? "t2.micro" : "m5.large"
  #   instance_type = var.environment == " " ? "t2.micro" : "m5.large"
  instance_type = var.environment == "production" && var.region == "us-east-1" ? "m5.large" : "t2.micro"
}