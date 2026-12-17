module "ec2" {
  source        = "../../modules/ec2"
  region        = "us-east-1"
  ami           = "ami-0a084a1652a5603a3"
  instance_type = "t2.micro"
}