# 1 vpc
resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16"

  tags={
    Name = "${var.client_name}_vpc"
    Managed_by ="${var.Managed_by}"
  }
}

# 2 Internet Gateway
resource "aws_internet_gateway" "terraform_igw1" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
    Name = "${var.client_name}_igw1"
    Managed_by ="${var.Managed_by}"
  }
}

# 3 public Subnet

resource "aws_subnet" "terraform_public_subnet_1" {
    vpc_id = aws_vpc.vpc1.id
    cidr_block = "10.0.1.0/24"

    tags = {
      Name = "${var.client_name}_public_subnet_1"
    Managed_by ="${var.Managed_by}"
    }
  
}

# 4 private Subnet

resource "aws_subnet" "terraform_private_subnet_1" {
    vpc_id = aws_vpc.vpc1.id
    cidr_block = "10.0.2.0/24"

    tags = {
      Name = "${var.client_name}_private_subnet_1"
      Managed_by ="${var.Managed_by}"
    }
  
}


# 5 Public Route Table
resource "aws_route_table" "terraform_public_route_table_1" {
  vpc_id = aws_vpc.vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terraform_igw1.id
  }

  tags = {
    Name       = "${var.client_name}_public_route_table_1"
    Managed_by = "${var.Managed_by}"
  }
}

# 6 private route table
resource "aws_route_table" "terraform_private_route_table_1" {
  vpc_id = aws_vpc.vpc1.id

  
  tags = {
      Name = "${var.client_name}_private_route_table_1"
      Managed_by ="${var.Managed_by}"
    }

}

#7 public subnet1 association

resource "aws_route_table_association" "terraform_public_subnet_to_public_route_table_1" {
  subnet_id = aws_subnet.terraform_public_subnet_1.id
  route_table_id = aws_route_table.terraform_public_route_table_1.id
}


#8 private subnet1 association

resource "aws_route_table_association" "terraform_private_subnet_to_private_route_table_1" {
  subnet_id = aws_subnet.terraform_private_subnet_1.id
  route_table_id = aws_route_table.terraform_private_route_table_1.id
}

# Security Group

resource "aws_security_group" "terraform_security_group_1" {
  name   = "${var.client_name}_security_group_1"
  vpc_id = aws_vpc.vpc1.id

  # Allow all traffic inside VPC
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [aws_vpc.vpc1.cidr_block]
  }

  # Allow HTTP traffic from anywhere
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow HTTPS traffic
ingress {
  from_port   = 443
  to_port     = 443
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
# Allow SSH traffic
ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["157.51.76.238/32"]
}

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name       = "${var.client_name}_security_group"
    Managed_by = "${var.Managed_by}"
  }
}


# Database Security Group

resource "aws_security_group" "terraform_db_security_group_1" {
  name   = "${var.client_name}_db_security_group"
  vpc_id = aws_vpc.vpc1.id

  # Allow MySQL traffic only from Web Server
  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [
      aws_security_group.terraform_security_group_1.id
    ]
  }

  # Allow outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name       = "${var.client_name}_db_security_group"
    Managed_by = var.Managed_by
  }
}


