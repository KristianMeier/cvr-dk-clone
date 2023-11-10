output "mtc_internet_gateway" {
  description = "The internet gateway associated with the VPC"
  value       = aws_internet_gateway.mtc_internet_gateway
}
