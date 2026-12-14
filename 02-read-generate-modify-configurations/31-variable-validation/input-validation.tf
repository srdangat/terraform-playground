/*
Many times, the terraform plan would run properly without errors; however, as soon as you run terraform apply, you get an error.
For many of the resources,terraform and its associated providrs will validate the input so that any potential errors can be detected quickly.
The input variable validation feature allows you to enforce certain rules or constraints on the values that can be assigned to input variables.
It allows organizations to ensure consistency and adhere to oraganizational best practices.
Allows organzation to make your terraform code more predictable.
Allows organizations to catch misconfugurations at an early stage, saving time and potential infrastructure issues.
*/

variable "db_password" {
  type        = string
  description = "Password for the database"

  validation {
    condition     = length(var.db_password) >= 12
    error_message = "Database password must be at least 12 characters long"
  }
}

variable "environment" {
  type        = string
  description = "The deployment environment"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, or prod."
  }
}