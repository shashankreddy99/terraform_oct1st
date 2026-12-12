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
resource "aws_instance" "Terraform-instance1" {
 ami = var.ami
 instance_type = var.type_instance[dev]
 provider = aws.virgina
 tags = {
   name = "terraform-Instance"
   Teamname = "Devops"
 }
}

#resource block - us-east-1
resource "aws_instance" "Terraform-instance2" {
 ami = var.ami
 instance_type = var.type_instance1[1]
 provider = aws.virgina
 tags = {
   name = "terraform-Instance"
   Teamname = "Devops"
 }
}

#resource block - us-east-1
#if you want to create multiple instance with different types but you have to use the single resource block and single variable block
#use set string 
resource "aws_instance" "Terraform-instance3" {
 ami = var.ami
 for_each   = var.type_instance2
 instance_type = each.value 
 provider = aws.virgina
 tags = {
   name = "terraform-Instance"
   Teamname = "Devops"
 }
}


#resource block - ohio
resource "aws_instance" "Terraform-instance" {
 ami = var.ami
 instance_type = var.type_instance[0]
}