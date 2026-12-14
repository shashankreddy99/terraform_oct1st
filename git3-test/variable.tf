#variable block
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

variable "vpc_cidr" {
  default = "10.3.0.0/16"
}

variable "vpc_name" {
  default = "terraform_vpc"
}