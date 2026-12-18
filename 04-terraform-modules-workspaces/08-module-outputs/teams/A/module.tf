provider "aws" {
  region = "us-east-1"
}

module "ec2" {
  source        = "../../modules/ec2"
  ami           = "ami-0a084a1652a5603a3"
  instance_type = "t2.micro"
}

resource "aws_eip" "this" {
  domain   = "vpc"
  /*
  Accesing child module output
   module.<module_name>.<output_name>
  */
  instance = module.ec2.instance_id
}