#variable block - map string
variable "type_instance" {
  description = "This is Ec2-instance type"
  type = map(string)
  default = {
    dev = "t3.micro"
    test = "t2.micro"
    prod = "t3.medium"

  }
}

#variable block - list string 
variable "type_instance1" {
  description = "This is Ec2-instance type"
  type = list(string)
  default = ["t3.micro","t2.micro","t3.medium"]
}

#variable block - set string 
variable "type_instance2" {
  description = "This is Ec2-instance type"
  type = set(string)
  default = ["t3.micro","t2.micro"]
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