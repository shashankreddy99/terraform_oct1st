resource "aws_route_table" "sampleprojrt" {
  vpc_id = aws_vpc.sampleproj.id 
  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.sampleproj-igw.id
  }
  tags = {
    Name = "${var.vpc_name}-rt"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id = aws_subnet.sampleraj_subnet1.id
  route_table_id = aws_route_table.sampleprojrt
}