output "lambda_arn" {
  description = "The lambda arn"
  value       = aws_lambda_function.cvr_dk.arn
}