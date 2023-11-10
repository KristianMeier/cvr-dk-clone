output "s3_bucket" {
  description = "The S3 bucket"
  value       = aws_s3_bucket.bucket
}

output "s3_bucket_server_side_encryption_configuration" {
  description = "Server-side encryption configuration for the S3 bucket"
  value       = aws_s3_bucket_server_side_encryption_configuration.bucket_sse
}

output "s3_bucket_lifecycle_configuration" {
  description = "Lifecycle configuration for the S3 bucket"
  value       = aws_s3_bucket_lifecycle_configuration.bucket_lifecycle
}

output "iam_policy_s3_access" {
  description = "IAM policy for S3 access"
  value       = aws_iam_policy.s3_access_policy
}

output "s3_bucket_versioning" {
  description = "Versioning configuration for the S3 bucket"
  value       = aws_s3_bucket_versioning.bucket_versioning
}

output "s3_bucket_policy" {
  description = "Policy attached to the S3 bucket"
  value       = aws_s3_bucket_policy.bucket_policy
}

output "cloudfront_origin_access_identity" {
  description = "CloudFront Origin Access Identity for S3 bucket"
  value       = aws_cloudfront_origin_access_identity.oai
}

output "cloudfront_distribution" {
  description = "CloudFront distribution configuration"
  value       = aws_cloudfront_distribution.distribution
}


output "cloudfront_domain_name" {
  value       = var.create_cloudfront ? aws_cloudfront_distribution.distribution[0].domain_name : ""
  description = "The domain name of the CloudFront distribution"
}


