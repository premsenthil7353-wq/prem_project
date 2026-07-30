provider "aws" {
  region = "us-west-2"
}

# VPC
resource "aws_vpc" "prem_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "prem_vpc"
  }
}

# Public Subnet 1
resource "aws_subnet" "prem_public_subnet01" {
  vpc_id                  = aws_vpc.prem_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "prem_public_subnet01"
  }
}

# Public Subnet 2
resource "aws_subnet" "prem_public_subnet02" {
  vpc_id                  = aws_vpc.prem_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-west-2b"
  map_public_ip_on_launch = true

  tags = {
    Name = "prem_public_subnet02"
  }
}

# Private Subnet 1
resource "aws_subnet" "prem_private_subnet01" {
  vpc_id            = aws_vpc.prem_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-west-2a"

  tags = {
    Name = "prem_private_subnet01"
  }
}

# Private Subnet 2
resource "aws_subnet" "prem_private_subnet02" {
  vpc_id            = aws_vpc.prem_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-west-2b"

  tags = {
    Name = "prem_private_subnet02"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "prem_igw" {
  vpc_id = aws_vpc.prem_vpc.id

  tags = {
    Name = "prem_igw"
  }
}

# Public Route Table
resource "aws_route_table" "prem_public_rt" {
  vpc_id = aws_vpc.prem_vpc.id

  tags = {
    Name = "prem_public_rt"
  }
}

# Default Route to Internet
resource "aws_route" "prem_public_route" {
  route_table_id         = aws_route_table.prem_public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.prem_igw.id
}

# Associate Public Subnet 1
resource "aws_route_table_association" "prem_public_subnet01_assoc" {
  subnet_id      = aws_subnet.prem_public_subnet01.id
  route_table_id = aws_route_table.prem_public_rt.id
}

# Associate Public Subnet 2
resource "aws_route_table_association" "prem_public_subnet02_assoc" {
  subnet_id      = aws_subnet.prem_public_subnet02.id
  route_table_id = aws_route_table.prem_public_rt.id
}