################################################################################################################################
#                                              VPC Module
################################################################################################################################

resource "aws_vpc" "website-monitoring-vpc" {
  cidr_block = var.vpc-cidr
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = {
    Name = "Website Monitoring VPC"
  }
}


################################################################################################################################
#                                              VPC - Subnet
################################################################################################################################

#Public Subnet

resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  cidr_block = var.public-subnet-cidr
  availability_zone = var.az-1
  map_public_ip_on_launch = true
  tags = {
    Name = "Website Monitoring Public Subnet"
  }
}

#Private Subnet

resource "aws_subnet" "private-subnet" {
  count = var.enable-private-subnet ? 1:0    
  vpc_id = aws_vpc.website-monitoring-vpc.id
  cidr_block = var.private-subnet-cidr
  availability_zone = var.az-1
  tags = {
    Name = "Website Monitoring Private Subnet"
  }
}


################################################################################################################################
#                                            VPC - Gateways
################################################################################################################################

#Internet Gateway

resource "aws_internet_gateway" "website-monitoring-igw" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  tags = {
    Name = "Website Monitoring IGW"
  }
}

#Elastic IP (For NAT Gateway)

resource "aws_eip" "website-monitoring-eip" {
  count = var.enable-private-subnet ? 1:0
  domain = "vpc"
  tags = {
    Name = "Website Monitoring Elastic IP"
  }
}

#NAT Gateway

resource "aws_nat_gateway" "website-monitoring-nat" {
  count = var.enable-private-subnet ? 1:0
  allocation_id = aws_eip.website-monitoring-eip[count.index].id
  subnet_id = aws_subnet.public-subnet.id
  tags = {
    Name = "Website Monitoring NAT Gateway"
  }
}

################################################################################################################################
#                                            VPC - Route Tables
################################################################################################################################

#Public Route Table

resource "aws_route_table" "public-route-table" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  route {
    gateway_id = aws_internet_gateway.website-monitoring-igw.id
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = "Website Monitoring Public Route Table"
  }
}

#Private Route Table

resource "aws_route_table" "private-route-table" {
  count = var.enable-private-subnet ? 1:0
  vpc_id = aws_vpc.website-monitoring-vpc.id
  route {
    gateway_id = aws_nat_gateway.website-monitoring-nat[count.index].id
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = "Website Monitoring Private Route Table"
  }
}

################################################################################################################################
#                                     VPC - Route Table Association
################################################################################################################################

#Public Route Table Association

resource "aws_route_table_association" "public-rt" {
  route_table_id = aws_route_table.public-route-table.id
  subnet_id = aws_subnet.public-subnet.id
}

#Private Route Table Association

resource "aws_route_table_association" "private-rt" {
  count = var.enable-private-subnet ? 1:0
  route_table_id = aws_route_table.private-route-table[count.index].id
  subnet_id = aws_subnet.private-subnet[count.index].id
}

