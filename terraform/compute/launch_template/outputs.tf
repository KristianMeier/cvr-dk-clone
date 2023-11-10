output "dev_node_launch_template" {
  description = "The launch template for the development node"
  value       = aws_launch_template.dev_node_lt
}
