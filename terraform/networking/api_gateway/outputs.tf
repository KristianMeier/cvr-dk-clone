output "api_gateway_rest_api" {
  description = "The API Gateway REST API"
  value       = aws_api_gateway_rest_api.api
}

output "api_gateway_method_root_get" {
  description = "The GET method on the root resource of the API Gateway"
  value       = aws_api_gateway_method.root_get
}

output "api_gateway_integration_root_get" {
  description = "The integration for the GET method on the root resource of the API Gateway"
  value       = aws_api_gateway_integration.root_get_integration
}

output "api_gateway_deployment" {
  description = "The deployment of the API Gateway"
  value       = aws_api_gateway_deployment.deployment
}