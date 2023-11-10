output "iam_role_lambda_role" {
  description = "The IAM role used for Lambda"
  value       = aws_iam_role.lambda_role
}

output "iam_role_policy_attachment_lambda_logs" {
  description = "The IAM role policy attachment for Lambda logs"
  value       = aws_iam_role_policy_attachment.lambda_logs
}

output "lambda_function_cvr_dk" {
  description = "The Lambda function configuration"
  value       = aws_lambda_function.cvr_dk
}

output "lambda_permission_apigw" {
  description = "The Lambda permission for API Gateway"
  value       = aws_lambda_permission.apigw
}