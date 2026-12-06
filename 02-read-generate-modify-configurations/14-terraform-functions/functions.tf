provider "aws" {
  region = var.region
}

/*
resource "aws_iam_user" "user" {
  name = "sanket"
}

resource "aws_iam_user_policy" "policy" {
  name = "sanket-user-policy"
  user = aws_iam_user.user.name

  policy = file("./iam-user-policy.json")
}
*/

variable "region" {
  default = "us-east-1"
}

variable "tags" {
  type    = list(any)
  default = ["firstec2", "secondec2"]
}

variable "ami" {
  type = map(any)
  default = {
    us-east-1  = "ami-000d209a4fc9822c4"
    us-west-2  = "ami-06c835a3034dd8168"
    ap-south-1 = "ami-0717b6e82876e98bf"
  }
}

resource "aws_instance" "app-dev" {
  ami           = lookup(var.ami, var.region)
  instance_type = "t2.micro"
  count         = length(var.tags)

  tags = {
    Name         = element(var.tags, count.index)
    CreationDate = formatdate("DD MMM YYYY hh:mm: ZZZ", timestamp())
  }
}

/*
lookup(map, key, default)
lookup({us-east-1  = "ami-000d209a4fc9822c4", us-west-2  = "ami-06c835a3034dd8168" , ap-south-1 = "ami-0717b6e82876e98bf"},"us-east-1")

length(["firstec2", "secondec2"])

element(list, index)
element(["firstec2", "secondec2"], 1)
*/