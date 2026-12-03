provider "aws" {
  region = "us-east-1"
}

resource "aws_eip" "eip" {
  domain = "vpc"
}

resource "aws_instance" "web" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t2.micro"
}

# Retrieve the public_ip attribute from the EC2 instance
output "instance_public_ip" {
  value = aws_instance.web.public_ip
}

/*
1. Each resource type has predefined attributes determined by the provider.
2. Attributes provide information about the resources.
3. Attributes are used to retrieve resource details.
4. Attributes are referenced using resource type and resource name.
5. Attribute reference syntax: resource_type.resource_name.attribute_name
6. Attributes can be used inside output blocks.
7. Not all attributes need to be declared manually.
8. Some attributes are automatically generated after resource creation.
*/