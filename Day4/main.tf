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
 count = 2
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

resource "aws_s3_bucket" "TerraformBucketOct1st" {
  bucket = "terraform-bucket-oct1st"

  tags = {
    Name = "TerraformBucketOct1st"
    Environment = "Devops"
  }
}

resource "aws_dynamodb_table" "terraform-lock" {
  name = "terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LOCKID"

  attribute {
    name = "LOCKID"
    type = "S"
  }

  tags = {
    Name = "TerraformLockTable"
    Environment = "Devops"
  }
}