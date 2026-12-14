/*
The check block can validate your infra outside the usual resource lifecycle.
Every check block must have at least one assert block.
Each assert block has a condition and error_message attribute.
Example: Check the AWS Budget and warn if Budget has exceeded.
Ref: https://www.hashicorp.com/en/blog/8-terraform-continuous-validation-use-cases-for-aws-google-cloud-and-azure
*/

check "website_check" {
  data "http" "terraform_io" {
    url = "https://terraform.io"
  }

  assert {
    condition     = data.http.terraform_io.status_code == 200
    error_message = "Website is not running. Please check."
  }
}