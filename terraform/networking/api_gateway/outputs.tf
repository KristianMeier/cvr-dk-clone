output "api_gatewau_execution_arn" {
  description = "The execution ARN of the API Gateway"
  value       = aws_api_gateway_deployment.deployment.execution_arn
}