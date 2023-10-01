output "aws-s3-bucket_my-bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn
}

output "aws-instance_dev-node_public_ip" {
  value = aws_instance.dev_node.public_ip
}

output "aws-eip_dev-node-eip_public-ip" {
  value = aws_eip.dev_node_eip.public_ip
}

# output "aws-instance_dev-node_public_ip_2023" {
#   value = aws_instance.dev_node_2023.public_ip
# }

# output "aws-eip_dev-node-eip_public-ip_2023" {
#   value = aws_eip.dev_node_eip_2023.public_ip
# }

# output "name_servers" {
#   value       = aws_route53_zone.kkm_zone.name_servers
#   description = "The name servers for the hosted zone. Set these at your domain registrar to delegate the domain to AWS Route 53."
# }

# output "alb_url" {
#   description = "The URL of the Application Load Balancer."
#   value       = "http://${aws_lb.alb.dns_name}"
# }

# output "host" {
#   description = "The connection endpoint"
#   value       = aws_db_instance.example.endpoint
# }

# output "rds_username" {
#   description = "The admin username for RDS instance"
#   value       = aws_db_instance.example.username
# }

# output "rds_password" {
#   description = "The admin password for RDS instance"
#   value       = aws_db_instance.example.password
#   sensitive   = true
# }

# output "rds_name" {
#   description = "The database identifier"
#   value       = aws_db_instance.example.identifier
# }
