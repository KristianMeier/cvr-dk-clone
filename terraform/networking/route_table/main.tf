resource "aws_route_table" "mtc_public_rt" {
  vpc_id = var.vpc_id

  tags = {
    Name = "dev-public-rt"
  }
}

resource "aws_route" "default_route" {
  route_table_id         = var.public_subnet_id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.internet_gateway_id
}

resource "aws_route_table_association" "mtc_public_assoc" {
  subnet_id      = var.public_subnet_id
  route_table_id = aws_route_table.mtc_public_rt.id
}