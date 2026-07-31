resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id 
  tags = {
    Name = "mern-igw"
  }
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "mern-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main.id 
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-south-2a"
  map_public_ip_on_launch = true 

  tags = {
    Name = "public-subnet"
  }
}


resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id 

  route = {
    cidr_block= "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main
  }
  tags= {
    Name = "Public-route-service    "
    }
}