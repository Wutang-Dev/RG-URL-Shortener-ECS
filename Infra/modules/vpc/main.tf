resource "aws_vpc" "RG_URL_Shortener_VPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "${var.tag_name}-vpc"
  }
}
resource "aws_subnet" "public" {
  for_each = {
    public_1a = var.public_subnet_1a_cidr
    public_1b = var.public_subnet_1b_cidr
  }
  vpc_id                  = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block              = each.value
  availability_zone       = var.availability_zones[each.key == "public_1a" ? 0 : 1]
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.tag_name}-${each.key}"
  }
}
resource "aws_subnet" "private" {
  for_each = {
    private_1a = var.private_subnet_1a_cidr
    private_1b = var.private_subnet_1b_cidr
  }
  vpc_id            = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block        = each.value
  availability_zone = var.availability_zones[each.key == "private_1a" ? 0 : 1]
  tags = {
    Name = "${var.tag_name}-${each.key}"
  }
}
resource "aws_subnet" "private_data" {
  for_each = {
    private_data_1a = var.private_subnet_data_1a_cidr
    private_data_1b = var.private_subnet_data_1b_cidr
  }
  vpc_id            = aws_vpc.RG_URL_Shortener_VPC.id
  cidr_block        = each.value
  availability_zone = var.availability_zones[each.key == "private_data_1a" ? 0 : 1]
  tags = {
    Name = "${var.tag_name}-${each.key}"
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

resource "aws_route_table_association" "public_subnets" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private_subnets" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_data_subnets" {
  for_each = aws_subnet.private_data

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}
