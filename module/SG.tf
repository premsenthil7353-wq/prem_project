resource "aws_security_group" "prem_sg" {
  name        = "prem-sg"
  description = "Security group for EC2 instance"
  vpc_id      = aws_vpc.prem_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.cidr_blocks
  
}

egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr_blocks
  
}
tags = {
    Name = "prem-sg"
  }
}