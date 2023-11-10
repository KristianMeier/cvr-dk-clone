output "mtc_public_subnet" {
  description = "The first public subnet in the MTC VPC"
  value       = aws_subnet.mtc_public_subnet
}

output "mtc_public_subnet_2" {
  description = "The second public subnet in the MTC VPC"
  value       = aws_subnet.mtc_public_subnet_2
}
