provider "aws" {
  region = "us-east-1"
}

variable "ami" {
  description = "This is AMI for instance"
}

variable "instance_type" {
  description = "This is instance type"
}

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami = var.ami
  instance_type = var.instance_type
}