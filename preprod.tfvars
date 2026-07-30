  ami             = "ami-071d641d6d46d34f8"
  instance_type   = "t3.micro"
  key_name        = "dvops_prem"
  security_groups = ["prem-sg"]
  cidr_blocks     = ["0.0.0.0/0"]
  tags            = {
    Name = "preprod_server"
  }
    
    
