output "instance_profile_arn" {
  value = aws_iam_instance_profile.ec2_profile.arn
}

output "dynamodb_table" {
  description = "The DynamoDB table resource"
  value       = aws_dynamodb_table.my_table
}

output "iam_role_ec2_dynamodb" {
  description = "The IAM role for EC2 DynamoDB access"
  value       = aws_iam_role.ec2_dynamodb_role
}

output "iam_policy_dynamodb" {
  description = "The IAM policy for DynamoDB access"
  value       = aws_iam_policy.dynamodb_policy
}

output "iam_role_policy_attachment_dynamodb" {
  description = "The IAM role policy attachment for DynamoDB"
  value       = aws_iam_role_policy_attachment.dynamodb_attachment
}

output "iam_instance_profile_ec2" {
  description = "The IAM instance profile for EC2"
  value       = aws_iam_instance_profile.ec2_profile
}
