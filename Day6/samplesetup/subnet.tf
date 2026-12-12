resource "aws_subnet" "sampleraj_subnet1" {
  vpc_id = aws_vpc.sampleproj.id
  cidr_block = var.subnet1_cidr
  availability_zone = var.az1
  tags = {
    Name = "${var.vpc_name}-subnet1"
  }
}

resource "aws_internet_gateway" "sampleproj-Igw" {
  vpc_id = aws_vpc.sampleproj.id
  tags = {
    Name = "${var.vpc_name}-igw"
    owner = "satya"
    environment = var.environment
  }
}