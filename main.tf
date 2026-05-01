# 1. AWS Provider
provider "aws" {
  region = "us-east-1"
}

# 2. The Fenced-in Land (VPC)
resource "aws_vpc" "custom_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true # Allows AWS to give our servers domain names
  enable_dns_hostnames = true

  tags = {
    Name = "Enterprise-VPC"
  }
}

# 3. The Front Door (Internet Gateway)
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.custom_vpc.id # Attach it to the VPC we just created

  tags = {
    Name = "Enterprise-IGW"
  }
}

# 4. Public Subnet 1 (In Availability Zone A)
resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.custom_vpc.id
  cidr_block              = "10.0.1.0/24" # Gives us 256 IP addresses
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true # Automatically give servers a public IP so we can access them

  tags = {
    Name = "Public-Subnet-1a"
  }
}

# 5. Private Subnet 1 (In Availability Zone A)
resource "aws_subnet" "private_subnet_1" {
  vpc_id            = aws_vpc.custom_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"
  # Notice there is NO "map_public_ip" here. This is hidden!

  tags = {
    Name = "Private-Subnet-1a"
  }
}

# 6. The Route Table (The Hallway Sign)
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.custom_vpc.id

  # This rule says: "Any traffic heading to the internet (0.0.0.0/0), go out the IGW"
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "Public-Route-Table"
  }
}

# 7. Associate the Route Table with the Public Subnet
resource "aws_route_table_association" "public_rt_assoc_1" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

# 8. Public Subnet 2 (In Availability Zone B)
resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = aws_vpc.custom_vpc.id
  cidr_block              = "10.0.3.0/24" 
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet-1b"
  }
}

# 9. Private Subnet 2 (In Availability Zone B)
resource "aws_subnet" "private_subnet_2" {
  vpc_id            = aws_vpc.custom_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Private-Subnet-1b"
  }
}

# 10. Associate the new Public Subnet with our existing Route Table
resource "aws_route_table_association" "public_rt_assoc_2" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

