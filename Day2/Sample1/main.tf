#provider block 

provider "aws" {
    alias = "virgina"
    region = "us-east-1"
  
}

provider "aws" {
    alias = "ohio"
    region = "us-east-2"
  
}

variable "type_instance" {
  default = "t2.micro"
  description = "This is Ec2-instance type"
  type = string
}

variable "ami" {
   default = "ami-09c813fb71547fc4f"
  description = "This is ami type"
  type = string
}

#resource block - us-east-1
resource "aws_instance" "Terraform-instance" {
 ami = var.ami
 instance_type = var.type_instance
 provider = aws.virgina
 tags = {
   name = "terraform-Instance"
   Teamname = "Devops"
 }
}
#resource block - ohio
resource "aws_instance" "Terraform-instance" {
 ami = var.ami
 instance_type = var.type_instance
}