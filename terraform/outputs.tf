output "hej" {
  value = "hej"
}

output "lambda_arn"{
  value = module.lambda.lambda_arn
}

output "lambda_invoke_arn"{
  value = module.lambda.lambda_invoke_arn
} 