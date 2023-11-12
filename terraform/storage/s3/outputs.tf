output "s3_bucket_arn" {
  value       = aws_s3_bucket.bucket.arn
  description = "value of the s3 bucket arn"
}