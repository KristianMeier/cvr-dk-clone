variable "cloudfront_bucket_name" {
  description = "The name of the CloudFront bucket"
  type        = string
  default     = "kkm-terraform-cloudfront-bucket"
}

variable "flow_logs_bucket" {
  description = "value of the flow logs bucket"
  type        = string
  default     = "kkm-terraform-logs-bucket"
}

variable "dev_resource" {
  description = "Name given to the dev resources"
  type        = string
  default     = "dev-resource"
}

variable "prod_resource" {
  description = "Name given to the shared resources"
  type        = string
  default     = "prod-resource"
}

variable "shared_resource" {
  description = "The name of the prod environment"
  type        = string
  default     = "shared-resource"
}

variable "domain_name" {
  description = "The name of the domain"
  type        = string
  default     = "kkm-terraform.com"
}

variable "launch_template_name" {
  description = "The name of the launch template"
  type        = string
  default     = "${var.domain_name}-launch-template-${var.shared_resource}"
}

variable "launch_template_ami_id" {
  description = "AMI with amazon linux 2"
  type        = string
  default     = "ami-0b04706355ee837b1"
}