output "mtc_security_group" {
  description = "The security group for MTC"
  value       = aws_security_group.mtc_sg
}
