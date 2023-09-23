variable "volume_size" {
  description = "The size of the volume in GB"
  default     = 10
  type        = number
}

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

variable "ec2_s3_access_role" {
  type = any

  default = {
    Version = "2012-10-17",
    Statement = [
      {
        Action = "sts:AssumeRole",
        Principal = {
          Service = "ec2.amazonaws.com"
        },
        Effect = "Allow",
        Sid    = ""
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
