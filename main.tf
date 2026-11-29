provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "Alihuseyn-yeni-VPC"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Ali-Subnet"
  }
}

resource "aws_security_group" "main" {
  name   = "Ali-SG"
  vpc_id = aws_vpc.main.id
}
