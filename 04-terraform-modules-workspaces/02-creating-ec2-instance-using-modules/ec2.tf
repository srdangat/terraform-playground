module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.1.4"

  subnet_id = "subnet-00eee6296b0c8b27b"
}