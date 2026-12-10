provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myec2" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t2.micro"
}

/*
The -replace flag forces Terraform to destroy and recreate a specific resource during a plan or apply run, even if no configuration changes were detected
Use this when a resource is degraded, corrupted, or misconfigured outside of Terraform (e.g., a virtual machine's internal software crashed) and needs a fresh start

terraform apply -replace="Resource_address"
terraform apply -replace="aws_instance.myec2"
*/