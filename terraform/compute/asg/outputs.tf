output "dev_node_scale_down_policy" {
  description = "The scale down policy for the development node"
  value       = aws_autoscaling_policy.dev_node_scale_down
}

output "dev_node_scale_up_policy" {
  description = "The scale up policy for the development node"
  value       = aws_autoscaling_policy.dev_node_scale_up
}

output "dev_node_asg" {
  description = "The Auto Scaling Group for the development node"
  value       = aws_autoscaling_group.dev_node_asg
}