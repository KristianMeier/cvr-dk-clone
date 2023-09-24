resource "aws_kms_key" "cloudtrail_kms_key" {
  description             = "KMS Key for CloudTrail"
  enable_key_rotation     = true
  deletion_window_in_days = 7
}

resource "aws_kms_alias" "cloudtrail_kms_key_alias" {
  name          = "alias/MyCloudTrailKey"
  target_key_id = aws_kms_key.cloudtrail_kms_key.key_id
}

resource "aws_cloudtrail" "main" {
  name                          = "my-cloudtrail"
  s3_bucket_name                = aws_s3_bucket.my_bucket.bucket
  include_global_service_events = true
  is_multi_region_trail         = true

  # Enable log file validation
  enable_log_file_validation = true

  # Encrypt the logs with AWS Key Management Service (KMS)
  kms_key_id = aws_kms_key.cloudtrail_kms_key.arn
}