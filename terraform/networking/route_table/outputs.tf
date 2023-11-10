output "mtc_public_route_table" {
  description = "The public route table in the VPC"
  value       = aws_route_table.mtc_public_rt
}

output "default_route" {
  description = "The default route for the public route table"
  value       = aws_route.default_route
}

output "mtc_public_route_table_association" {
  description = "The association between the public route table and the subnet"
  value       = aws_route_table_association.mtc_public_assoc
}
