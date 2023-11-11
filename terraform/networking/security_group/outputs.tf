output "security_group_id" {
  description = "The security group for MTC"
  value       = aws_security_group.mtc_sg.id
}
