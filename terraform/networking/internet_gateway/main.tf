resource "aws_internet_gateway" "mtc_internet_gateway" {
  vpc_id = var.vpc_id

  tags = {
    Name = "dev-igw"
  }
}