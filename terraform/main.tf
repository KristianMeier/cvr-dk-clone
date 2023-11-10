terraform {
  required_version = ">= 0.14.0"

  cloud {
    organization = "krme-org"

    workspaces {
      name = "kkm-terraform-development"
    }
  }
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

# Compute
module "lambda" {
  source                    = "./compute/lambda"
  api_gateway_execution_arn = module.api_gateway.execution_arn
}

module "launch_template" {
  source = "./compute/launch_template"
}

module "placement_group" {
  source = "./compute/placement_group"
}

module "asg" {
  source = "./compute/asg"
}

# Networking
module "api_gateway" {
  source = "./networking/api_gateway"
}

module "internet_gateway" {
  source = "./networking/internet_gateway"
}

module "vpc" {
  source = "./networking/vpc"
}

module "route_table" {
  source = "./networking/route_table"
}

module "security_group" {
  source = "./networking/security_group"
}

module "subnet" {
  source = "./networking/subnet"
}

# Storage

module "cloudfront_bucket" {
  source            = "./storage/s3"
  bucket_name       = var.cloudfront_bucket_name
  create_cloudfront = true
}

module "logs_bucket" {
  source      = "./storage/s3"
  bucket_name = var.flow_logs_bucket
}


# Databases
module "dynamo_db" {
  source = "./database/dynamo_db"
}

# Security
module "key_pair" {
  source = "./security/key_pair"
}


# Notifications
module "sns" {
  source = "./notifications/sns"
}

# Monitoring
module "flow_logs" {
  source = "./monitoring/flow_logs"
}

module "cloudwatch" {
  source = "./monitoring/cloudwatch"
}

# Load balancers

module "alb" {
  source = "./load_balancer/alb"
}

module "alb_listener" {
  source = "./load_balancer/alb_listener"
}

module "alb_target_group" {
  source = "./load_balancer/alb_target_group"
}

# DNS
module "route_53_zone" {
  source = "./dns/route_53_zone"
}

module "route_53_record" {
  source          = "./dns/route_53_record"
  cert            = module.acm.cert
  cert_validation = module.acm.cert_validation
  kkm_zone_id     = module.route_53_zone.kkm_zone.zone_id
}

# Certificates
module "acm" {
  source = "./certificate/acm"
  kkm_root_A_record = module.route_53_record.kkm_root_A_record
  kkm_www_A_record = module.route_53_record.kkm_www_A_record
  cert_validation_1 = module.route_53_record.cert_validation_1
  cert_validation_2 = module.route_53_record.cert_validation_2
  kkm_zone_id       = module.route_53_zone.kkm_zone.zone_id
}







