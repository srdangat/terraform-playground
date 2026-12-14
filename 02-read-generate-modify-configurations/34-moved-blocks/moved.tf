/*
Terraform understands moving or renaming an object as an intent to destroy the object
at the old address and to create a new object at the new address.
Using moved blocks, Terraform treats an existing object at the old address as if it now belongs to the new address.
*/

provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "payment_db_sg" {
  name = "database-sg"
}

moved {
  from = aws_security_group.db_sg
  to   = aws_security_group.payment_db_sg
}