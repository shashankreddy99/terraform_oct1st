resource "aws_instance" "sampleproj_ec2" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = aws_subnet.sampleraj_subnet1.id
    security_groups = [aws_security_group.samplerajSG.name]
    tags = {
        Name = "{var.vpc_name}-ec2"
    }
  user_data = <<-EOF
           #!/bin/bash
           sudo yum install nginx -y
           sudo service nginx start
           EOF
}