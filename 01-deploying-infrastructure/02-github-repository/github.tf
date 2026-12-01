terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {}


resource "github_repository" "example" {
  name        = "example"
  description = "Created and managed by Terraform"
  visibility  = "public"

}