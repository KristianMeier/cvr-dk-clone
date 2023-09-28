output "aws-instance_dev-node_public_ip" {
  value = aws_instance.dev_node.public_ip
}

output "aws-s3-bucket_my-bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn
}

output "aws-eip_dev-node-eip_public-ip" {
  value = aws_eip.dev_node_eip.public_ip
}

output "name_servers" {
  value       = aws_route53_zone.kkm_zone.name_servers
  description = "The name servers for the hosted zone. Set these at your domain registrar to delegate the domain to AWS Route 53."
}

output "alb_url" {
  description = "The URL of the Application Load Balancer."
  value       = "http://${aws_lb.alb.dns_name}"
}