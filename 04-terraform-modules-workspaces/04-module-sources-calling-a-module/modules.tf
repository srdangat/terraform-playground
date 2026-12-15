/*
Module source code can be present in wide variety of locations

1. Github
module "vpc" {
  source = "github.com/terraform-aws-modules/terraform-aws-vpc"
}

2. HTTP URLs
module "example" {
  source = "https://example.com/modules/ec2.zip"
}

3. S3 Buckets
module "example" {
  source = "s3::https://s3-eu-west-1.amazonaws.com/example-bucket/modules/ec2.zip"
}

4. Terraform Registry
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.21.0"
}

5. Local paths:
module "ec2" {
    source = "../modules/ec2"
}

6. Generic Git Repositories:
module "vpc" {
  source = "git::https://example.com/vpc.git"
}

*/

module "ec2" {
  source = "github.com/srdangat/terraform-ec2"
}