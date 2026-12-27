/*
- S3 backend allows terraform to store state file in a specific S3 bucket
- Terraform should have required access to the S3 bucket to be able to push & pull state file to/from S3 bucket
*/

terraform {
  backend "s3" {
    bucket       = "srdangat-terraform-004"
    key          = "production.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}