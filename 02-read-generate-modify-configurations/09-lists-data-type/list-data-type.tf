/*
variable "my-list" {
  type = list
}

output "variable_value" {
  value = var.my-list
}
*/


provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myec2" {
  ami                    = "ami-000d209a4fc9822c4"
  instance_type          = "t2.micro"
  vpc_security_group_ids = ["sg-0525e47f81a8566d8", "sg-01ef012b02f8791db"]
}

/*
We can also specify the type of values expected in a list
1.list(string)
variable "fruits" {
  type    = list(string)
  default = ["apple", "banana", "orange"]
}

2.list(number)
variable "ports" {
  type    = list(number)
  default = [80, 443, 8080]
}

3.list(bool)
variable "statuses" {
  type    = list(bool)
  default = [true, false, true]
}

4.list(object)
variable "employees" {
  type = list(object({
    name = string
    age  = number
  }))

  default = [
    {
      name = "John"
      age  = 25
    },
    {
      name = "Alex"
      age  = 30
    }
  ]
}
*/