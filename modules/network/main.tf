# ---------------------
# VPC
# ---------------------
resource "aws_vpc" "reddit" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "reddit-vpc"
  }
}

# ---------------------
# Internet Gateway
# ---------------------
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.reddit.id

  tags = {
    Name = "reddit-igw"
  }
}

# ---------------------
# NAT Gateway
# ---------------------
resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = element([for s in aws_subnet.public : s.id], 0)

  tags = {
    Name = "reddit-nat"
  }
}

# ---------------------
# Public Subnets
# ---------------------
resource "aws_subnet" "public" {
  for_each = {for idx, cidr in var.public_subnet_cidrs : idx => cidr}

  vpc_id                  = aws_vpc.reddit.id
  cidr_block              = each.value
  map_public_ip_on_launch = true
  availability_zone       = var.availability_zones[each.key % length(var.availability_zones)]

  tags = {
    Name                               = "public-${each.value}"
    "kubernetes.io/cluster/reddit-cluster" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }
}

# ---------------------
# Private Subnets
# ---------------------
resource "aws_subnet" "private" {
  for_each = {for idx, cidr in var.private_subnet_cidrs : idx => cidr}

  vpc_id            = aws_vpc.reddit.id
  cidr_block        = each.value
  availability_zone = var.availability_zones[each.key % length(var.availability_zones)]

  tags = {
    Name                               = "private-${each.value}"
    "kubernetes.io/cluster/reddit-cluster" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }
}

