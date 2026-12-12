/*
1.create_before_destroy
- New replacement object is created first,and the prior object is destroyed after the replacement is created

2.prevent_destroy
- Terraform to reject with an error any plan that would destroy the infra object associated with the resource

3.ignore_changes
- Ignore certain changes to the live resource that does not match the configuration

4.replace_trigger_by
- Replaces the resource when any of the referenced item change
*/

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myec2" {
  #   ami           = "ami-077b05da33b42e8ba"
  ami           = "ami-0bea84de378110048"
  instance_type = "t2.micro"
  tags = {
    Name = "Web-Server"
  }
  lifecycle {
    create_before_destroy = true
    # prevent_destroy       = true
    ignore_changes = [tags, instance_type]
  }
}