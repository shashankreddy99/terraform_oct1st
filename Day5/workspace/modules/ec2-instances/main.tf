#provider block 

provider "aws" {
    alias = "virgina"
    region = "us-east-1"
  
}


#resource block - us-east-1
resource "aws_instance" "Terraform-instance" {
 ami = "ami-09c813fb71547fc4f"
 instance_type = "t3.micro"
 provider = aws.virgina
 count = 2
 tags = {
   name = "terraform-Instance"
   Teamname = "Devops"
 }
}