resource "aws_vpc" "RG_URL_Shortener_VPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "${var.tag_name}-vpc"
  }
}
resource "aws_subnet" "public_1a" {
  vpc_id                  = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block              = var.public_subnet_1a_cidr
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true
  tags = {
    Name = var.public_subnet_tag[0]
  }
}
resource "aws_subnet" "public_1b" {
  vpc_id                  = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block              = var.public_subnet_1b_cidr
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true
  tags = {
    Name = var.public_subnet_tag[1]
  }
}
resource "aws_subnet" "private_1a" {
  vpc_id            = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block        = var.private_subnet_1a_cidr
  availability_zone = var.availability_zones[0]
  tags = {
    Name = var.private_subnet_tag[0]
  }
}
resource "aws_subnet" "private_1b" {
  vpc_id            = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block        = var.private_subnet_1b_cidr
  availability_zone = var.availability_zones[1]
  tags = {
    Name = var.private_subnet_tag[1]
  }
}
resource "aws_subnet" "private_data_1a" {
  vpc_id            = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block        = var.private_subnet_data_1a_cidr
  availability_zone = var.availability_zones[0]
  tags = {
    Name = var.private_subnet_data_tag[0]
  }
}
resource "aws_subnet" "private_data_1b" {
  vpc_id            = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block        = var.private_subnet_data_1b_cidr
  availability_zone = var.availability_zones[1]
  tags = {
    Name = var.private_subnet_data_tag[1]
  }
}
resource "aws_internet_gateway" "RG_URL_Shortener_IGW" {
  vpc_id = aws_vpc.RG_URL_Shortener_VPC.id
  tags = {
    Name = "${var.tag_name}-igw"
  }
}
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.RG_URL_Shortener_VPC.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.RG_URL_Shortener_IGW.id
  }
  tags = {
    Name = "${var.tag_name}-public-rt"
  }
}
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.RG_URL_Shortener_VPC.id

  tags = {
    Name = "${var.tag_name}-private-rt"
  }
}

resource "aws_route_table_association" "public_1a" {
  subnet_id      = aws_subnet.public_1a.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_1b" {
  subnet_id      = aws_subnet.public_1b.id
  route_table_id = aws_route_table.public.id
}
resource "aws_route_table_association" "private_1a" {
  subnet_id      = aws_subnet.private_1a.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_1b" {
  subnet_id      = aws_subnet.private_1b.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_data_1a" {
  subnet_id      = aws_subnet.private_data_1a.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_data_1b" {
  subnet_id      = aws_subnet.private_data_1b.id
  route_table_id = aws_route_table.private.id
}
