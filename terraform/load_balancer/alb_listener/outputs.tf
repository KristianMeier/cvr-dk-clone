output "http_to_https_redirect_listener" {
  description = "The HTTP to HTTPS redirect listener"
  value       = aws_lb_listener.http_to_https_redirect
}

output "backend_listener_4000" {
  description = "The backend listener on port 4000"
  value       = aws_lb_listener.backend_listener_4000
}

output "https_listener_443" {
  description = "The HTTPS listener on port 443"
  value       = aws_lb_listener.https_listener_443
}
