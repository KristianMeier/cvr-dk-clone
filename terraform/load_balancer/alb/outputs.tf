output "dev_application_load_balancer" {
  description = "The application load balancer for development"
  value       = aws_lb.alb
}