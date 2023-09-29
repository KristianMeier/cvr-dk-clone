terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region                   = "eu-north-1"
  shared_credentials_files = ["~/.aws/credentials"]
  profile                  = "vscode"
}

#### NETWORKING ####
resource "aws_vpc" "mtc_vpc" {
  cidr_block           = "10.123.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "dev"
  }
}

resource "aws_subnet" "mtc_public_subnet" {
  vpc_id                  = aws_vpc.mtc_vpc.id
  cidr_block              = "10.123.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1a"

  tags = {
    Name = "dev-public"
  }
}

# 4-sides-movet
Højre-siden, 90 grader med uret
Oppe-siden, 90 med uret
Højre-siden, 90 grader mod uret
Oppe-siden, 90 mod uret


resource "aws_subnet" "mtc_public_subnet_2" {
  vpc_id                  = aws_vpc.mtc_vpc.id
  cidr_block              = "10.123.2.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1b"

  tags = {
    Name = "dev-public-eu-north-1b"
  }
}

resource "aws_internet_gateway" "mtc_internet_gateway" {
  vpc_id = aws_vpc.mtc_vpc.id

  tags = {
    Name = "dev-igw"
  }
}

resource "aws_route_table" "mtc_public_rt" {
  vpc_id = aws_vpc.mtc_vpc.id

  tags = {
    Name = "dev-public-rt"
  }
}

resource "aws_route" "default_route" {
  route_table_id         = aws_route_table.mtc_public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.mtc_internet_gateway.id
}

resource "aws_route_table_association" "mtc_public_assoc" {
  subnet_id      = aws_subnet.mtc_public_subnet.id
  route_table_id = aws_route_table.mtc_public_rt.id
}

resource "aws_security_group" "mtc_sg" {
  name        = "dev_sg"
  description = "dev security group"
  vpc_id      = aws_vpc.mtc_vpc.id

  ingress {
    from_port   = 0 # HTTP port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


resource "aws_eip" "dev_node_eip" {
  domain = "vpc"

  tags = {
    Name = "dev-node-eip"
  }
}

resource "aws_eip_association" "eip_assoc" {
  instance_id   = aws_instance.dev_node.id
  allocation_id = aws_eip.dev_node_eip.id
}

#### COMPUTE ####

resource "aws_key_pair" "mtc_auth" {
  # Run ssh-keygen -t rsa -f ~/.ssh/dev_node_key
  key_name   = "dev_node_key"
  public_key = file("~/.ssh/dev_node_key.pub")
}

resource "aws_placement_group" "spread_pg" {
  name     = "my-spread-placement-group"
  strategy = "spread"
}

resource "aws_instance" "dev_node" {
  ami                    = "ami-0d4f49135e57daf78"
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.mtc_auth.key_name
  vpc_security_group_ids = [aws_security_group.mtc_sg.id]
  subnet_id              = aws_subnet.mtc_public_subnet.id
  user_data              = file("../scripts/user-data-cvr-ern.sh")

  iam_instance_profile = aws_iam_instance_profile.ec2_access_profile.name

  root_block_device {
    volume_size = var.volume_size
  }

  tags = {
    Name = "dev-node"
  }
}

resource "aws_instance" "dev_node_2023" {
  ami                    = "ami-0d4f49135e57daf78"
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.mtc_auth.key_name
  vpc_security_group_ids = [aws_security_group.mtc_sg.id]
  subnet_id              = aws_subnet.mtc_public_subnet.id
  user_data              = file("../scripts/user-data-cvr-ern.sh")

  iam_instance_profile = aws_iam_instance_profile.ec2_access_profile.name

  root_block_device {
    volume_size = var.volume_size
  }

  tags = {
    Name = "dev-node-2023"
  }
}




