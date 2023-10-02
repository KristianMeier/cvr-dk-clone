variable "s3_access_policy" {
  type = any

  default = {
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket",
          "s3:CreateBucket"
        ],
        Resource = "arn:aws:s3:::krille-unikt-navn-hihi/*"
      }
    ]
  }
}

variable "s3_bucket_policy" {
  type = any

  default = {
    Version = "2012-10-17",
    Id      = "PolicyForCloudFrontPrivateContent",
    Statement = [
      {
        Sid    = "Grant CloudFront Origin Access Identity OAI permission to read the bucket",
        Effect = "Allow",
        Principal = {
          AWS = "arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity E3KQYHDS1D48EM"
        },
        Action   = "s3:GetObject",
        Resource = "arn:aws:s3:::krille-unikt-navn-hihi/*",
      },
    ],
  }
}

variable "ec2_s3_access_role" {
  type = any

  default = {
    Version = "2012-10-17",
    Id      = "CombinedPolicyForCloudFrontAndCloudTrail",
    Statement = [
      {
        Sid    = "Grant CloudFront Origin Access Identity OAI permission to read the bucket",
        Effect = "Allow",
        Principal = {
          AWS = "arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity E3KQYHDS1D48EM"
        },
        Action   = "s3:GetObject",
        Resource = "arn:aws:s3:::krille-unikt-navn-hihi/*",
      },
      {
        Sid    = "CloudTrailGetBucketAcl",
        Effect = "Allow",
        Principal = {
          Service = "cloudtrail.amazonaws.com"
        },
        Action   = "s3:GetBucketAcl",
        Resource = "arn:aws:s3:::krille-unikt-navn-hihi"
      },
      {
        Sid    = "CloudTrailPutObject",
        Effect = "Allow",
        Principal = {
          Service = "cloudtrail.amazonaws.com"
        },
        Action   = "s3:PutObject",
        Resource = "arn:aws:s3:::krille-unikt-navn-hihi/AWSLogs/*",
        Condition = {
          StringEquals = {
            "s3:x-amz-acl" = "bucket-owner-full-control"
          }
        }
      }
    ]
  }
}

variable "vpc_flow_logs_role" {
  type = any

  default = {
    Version = "2012-10-17",
    Statement = [
      {
        Action = "sts:AssumeRole",
        Effect = "Allow",
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
      }
    ]
  }
}


