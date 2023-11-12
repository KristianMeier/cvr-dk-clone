output "mtc_public_subnet_id" {
  description = "The first public subnet in the MTC VPC"
  value       = aws_subnet.mtc_public_subnet.id
}

output "mtc_public_subnet_2_id" {
  description = "The second public subnet in the MTC VPC"
  value       = aws_subnet.mtc_public_subnet_2.id
}
