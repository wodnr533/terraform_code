// VPC 생성
resource "aws_vpc" "user02-vpc" {
  cidr_block = var.cidr_block

  tags = {
    Name = "user02-vpc"
  }
}

// subnet 생성
resource "aws_subnet" "user02-public01" {
  vpc_id            = aws_vpc.user02-vpc.id # VPC ID
  cidr_block        = var.public_subnet_cidr[0]
  availability_zone = var.azs[0]

  tags = {
    Name = "user02-public01"
  }
}

resource "aws_subnet" "user02-public02" {
  vpc_id            = aws_vpc.user02-vpc.id # VPC ID
  cidr_block        = var.public_subnet_cidr[1]
  availability_zone = var.azs[1]

  tags = {
    Name = "user02-public02"
  }
}

resource "aws_subnet" "user02-private01" {
  vpc_id            = aws_vpc.user02-vpc.id # VPC ID
  cidr_block        = var.private_subnet_cidr[0]
  availability_zone = var.azs[0]

  tags = {
    Name = "user02-private01"
  }
}

resource "aws_subnet" "user02-private02" {
  vpc_id            = aws_vpc.user02-vpc.id # VPC ID
  cidr_block        = var.private_subnet_cidr[1]
  availability_zone = var.azs[1]

  tags = {
    Name = "user02-private02"
  }
}

// Internet Gateway 생성
resource "aws_internet_gateway" "user02-igw" {
  vpc_id = aws_vpc.user02-vpc.id

  tags = {
    Name = "user02-igw"
  }
}

// EIP 생성
resource "aws_eip" "user02-eip" {
  domain = "vpc"
  #depends_on = ["aws_internet_gateway.user02-igw"]
  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = "user02-eip"
  }
}

// NAT Gateway 생성
resource "aws_nat_gateway" "user02-nat-gw" {
  allocation_id = aws_eip.user02-eip.id
  subnet_id     = aws_subnet.user02-public01.id
  depends_on    = ["aws_internet_gateway.user02-igw"]
  tags = {
    Name = "user02-nat-gw"
  }
}

// Route Table 생성

resource "aws_default_route_table" "user02-public-rt" {
  default_route_table_id = aws_vpc.user02-vpc.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.user02-igw.id
  }

  tags = {
    Name = "user02-public-rt"
  }
}

// Public Subnet과 Route Table 연결
resource "aws_route_table_association" "user02-public01-rt-assoc" {
  subnet_id      = aws_subnet.user02-public01.id
  route_table_id = aws_default_route_table.user02-public-rt.id
}

resource "aws_route_table_association" "user02-public02-rt-assoc" {
  subnet_id      = aws_subnet.user02-public02.id
  route_table_id = aws_default_route_table.user02-public-rt.id
}

// Private Route Table 생성
resource "aws_route_table" "user02-private-rt" {
  vpc_id = aws_vpc.user02-vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.user02-nat-gw.id
  }
  tags = {
    Name = "user02-private-rt"
  }
}

// Private Subnet 과 Route Table 연결
resource "aws_route_table_association" "user02-private01-rt-assoc" {
  subnet_id      = aws_subnet.user02-private01.id
  route_table_id = aws_route_table.user02-private-rt.id
}

resource "aws_route_table_association" "user02-private02-rt-assoc" {
  subnet_id      = aws_subnet.user02-private02.id
  route_table_id = aws_route_table.user02-private-rt.id
}
