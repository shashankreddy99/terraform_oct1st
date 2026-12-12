provider "aws" {
  
}

module "ec2" {
  source = "./modules/ec2-instance"
  type_instance = "t3.micro"
  ami = "ami-09c813fb71547fc4f"
}