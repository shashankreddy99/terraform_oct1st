resource "aws_vpc" "sampleproj" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name = var.vpc_name
    Owner = "sathya" 
    environment = var.environment
  }
}

