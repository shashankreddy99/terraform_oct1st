resource "aws-security_group" "sampleprojSG" {
  name = "${var.vpc_name}-sg1"
  description = "Security group for $(var.vpc_name)"
  vpc_id = aws_vpc.sampleproj.id

  ingress = {
    from_port = 0
    to_port = 0 
    protocol = -1
    cidr_block = ["0.0.0.0/0"]
  }

  egress = {
    from_port = 0
    to_port = 0 
    protocol = -1
    cidr_block = ["0.0.0.0/0"]
  }
}