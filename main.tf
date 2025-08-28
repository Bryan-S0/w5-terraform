#This is the vpc code
resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16"  // class B 65k

  tags = {
    Name = "Terraform-Vpc"
    env = "Dev"
  }
}

// Internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
    Name = "Terraform-IGW"
  }
}  

// Subnet creation
resource "aws_subnet" "public1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.1.0/24"  // class C 254 ips
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-public-sub1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.2.0/24"  // class C 254 ips
  availability_zone = "us-east-1b"
  
  tags = {
    Name = "Terraform-public-sub2"
  }
}

// subnet creation private
resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.3.0/24"  // class C 254 ips
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-private-sub1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.4.0/24"  // class C 254 ips
  availability_zone = "us-east-1b"
  
  tags = {
    Name = "Terraform-private-sub2"
  }
}

// Security group
resource "aws_security_group" "web_access_sg" {
  name        = "web-access-security-group"
  description = "Security group allowing SSH, HTTP, and custom web access"
  vpc_id      = aws_vpc.vpc1.id

  # SSH access (port 22)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Allow from anywhere (consider restricting this in production)
    description = "Allow SSH access"
  }

  # HTTP access (port 80)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP access"
  }

  # Custom web port access (port 8080)
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow custom web port access"
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name        = "web-access-sg"
    Environment = "development"
    ManagedBy   = "terraform"
  }
}

output "security_group_id" {
  description = "The ID of the security group"
  value       = aws_security_group.web_access_sg.id
}

output "security_group_name" {
  description = "The name of the security group"
  value       = aws_security_group.web_access_sg.name
}