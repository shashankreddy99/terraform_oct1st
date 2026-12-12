#provider block 

provider "aws" {
    alias = "virgina"
    region = "us-east-1"
  
}

provider "aws" {
    alias = "ohio"
    region = "us-east-2"
  
}

#resource block - us-east-1
resource "aws_instance" "Terraform-instance" {
 ami = "ami-09c813fb71547fc4f"
 instance_type = "t3.micro"
 provider = aws.virgina
 tags = {
   name = "terraform-Instance"
   Teamname = "Devops"
 }
}
#resource block - ohio
resource "aws_instance" "Terraform-instance" {
 ami = "ami-09c813fb71547fc4f"
 instance_type = "t3.micro"
}