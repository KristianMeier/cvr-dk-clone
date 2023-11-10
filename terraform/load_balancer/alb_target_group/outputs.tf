output "front_end_target_group" {
  description = "The target group for the front-end"
  value       = aws_lb_target_group.front_end
}

output "backend_target_group" {
  description = "The target group for the backend"
  value       = aws_lb_target_group.backend
}
