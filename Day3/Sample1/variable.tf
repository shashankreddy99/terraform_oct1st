#variable block
variable "type_instance" {
  
}

variable "ami" {
 
}

variable "vpc_cidr" {
  default = "10.3.0.0/16"
}

variable "vpc_name" {
  default = "terraform_vpc"
}