/*
1.Explict Dependency:
explicit dependencies are manually declared using the depends_on meta-argument

2.Implict Dependency:
 implicit dependencies are automatically inferred when one resource references another's attribute
*/


provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "test" {
  bucket = "srdangat-dec-2k26"
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  # Explicit dependency: Forces Terraform to create the S3 bucket before creating this VPC
  depends_on = [aws_s3_bucket.test]
}

resource "aws_subnet" "example" {
  # Implicit dependency: Automatically waits for the VPC
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
}
