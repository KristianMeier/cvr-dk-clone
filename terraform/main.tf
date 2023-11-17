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

provider "aws" {
  region = "eu-north-1"
}

# Compute

module "ec2" {
  source             = "./compute/ec2"
  launch_template_id = module.launch_template.launch_template_id
  public_subnet_id   = module.subnet.public_subnet_id
  security_group_id  = module.security_group.security_group_id
  resource_type      = var.dev_resource

}
module "lambda" {
  source                    = "./compute/lambda"
  api_gateway_execution_arn = module.api_gateway.api_gateway_execution_arn
  resource_type             = var.shared_resource
}

module "launch_template" {
  source                    = "./compute/launch_template"
  key_pair_name             = module.key_pair.key_pair_name
  security_group_id         = module.security_group.security_group_id
  iam_instance_profile_name = module.dynamo_db.dynamodb_iam_instance_profile_name
  cloudfront_domain_name    = module.cloudfront_bucket.cloudfront_domain_name
  gateway_api_url           = module.api_gateway.api_gateway_url
  resource_type             = var.shared_resource
  placement_group_name      = module.placement_group.spread_placement_group_name
  domain_name               = var.domain_name
}

module "asg" {
  source                    = "./compute/asg"
  public_subnet_id          = module.subnet.public_subnet_id
  public_subnet_2_id        = module.subnet.public_subnet_2_id
  target_group_backend_arn  = module.alb_target_group.target_group_backend_arn
  target_group_frontend_arn = module.alb_target_group.target_group_frontend_arn
  launch_template_id        = module.launch_template.launch_template_id
  resource_type             = var.prod_resource
}

module "placement_group" {
  source   = "./compute/placement_group"
  env_name = var.env_name
}

# Networking
module "api_gateway" {
  source            = "./networking/api_gateway"
  lambda_arn        = module.lambda.lambda_arn
  lambda_invoke_arn = module.lambda.lambda_invoke_arn
  env_name          = var.env_name
}

module "internet_gateway" {
  source   = "./networking/internet_gateway"
  vpc_id   = module.vpc.vpc_id
  env_name = var.env_name
}

module "vpc" {
  source   = "./networking/vpc"
  env_name = var.env_name
}

module "route_table" {
  source              = "./networking/route_table"
  internet_gateway_id = module.internet_gateway.internet_gateway_id
  vpc_id              = module.vpc.vpc_id
  public_subnet_id    = module.subnet.public_subnet_id
  env_name            = var.env_name
}

module "security_group" {
  source = "./networking/security_group"
  vpc_id = module.vpc.vpc_id
}

module "subnet" {
  source   = "./networking/subnet"
  vpc_id   = module.vpc.vpc_id
  env_name = var.env_name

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
  source   = "./security/key_pair"
  env_name = var.env_name
}


# Notifications
module "sns" {
  source   = "./notifications/sns"
  env_name = var.env_name
}

# Monitoring
module "flow_logs" {
  source        = "./monitoring/flow_logs"
  s3_bucket_arn = module.logs_bucket.s3_bucket_arn
  vpc_id        = module.vpc.vpc_id
  env_name      = var.env_name
}

module "cloudwatch" {
  source                    = "./monitoring/cloudwatch"
  sns_topic_alarm_arn       = module.sns.sns_topic_alarm_arn
  sns_cpu_ok_arn            = module.sns.sns_cpu_ok_arn
  sns_insufficient_data_arn = module.sns.sns_insufficient_data_arn
  asg_name                  = module.asg.asg_name
  asg_scale_up_policy_arn   = module.asg.asg_scale_up_policy_arn
  asg_scale_down_policy_arn = module.asg.asg_scale_down_policy_arn
  env_name                  = var.env_name
}

# Load balancers

module "alb" {
  source             = "./load_balancer/alb"
  security_group_id  = module.security_group.security_group_id
  public_subnet_id   = module.subnet.public_subnet_id
  public_subnet_2_id = module.subnet.public_subnet_2_id
  env_name           = var.env_name
}

module "alb_listener" {
  source                    = "./load_balancer/alb_listener"
  alb_arn                   = module.alb.alb_arn
  target_group_backend_arn  = module.alb_target_group.target_group_backend_arn
  target_group_frontend_arn = module.alb_target_group.target_group_frontend_arn
  cert_validation_arn       = module.acm.cert_validation_arn
}

module "alb_target_group" {
  source   = "./load_balancer/alb_target_group"
  vpc_id   = module.vpc.vpc_id
  env_name = var.env_name
}

# DNS
module "route_53_zone" {
  source = "./dns/route_53_zone"
}

module "route_53_record" {
  source            = "./dns/route_53_record"
  alb_alias_name    = module.alb.alb_alias_name
  alb_alias_zone_id = module.alb.alb_alias_zone_id
  cert_dvo          = module.acm.cert_dvo
  kkm_zone_id       = module.route_53_zone.kkm_zone_id
}

# Certificates
module "acm" {
  source                 = "./certificate/acm"
  cert_validation_1_fdqn = module.route_53_record.cert_validation_1_fdqn
  cert_validation_2_fdqn = module.route_53_record.cert_validation_2_fdqn
  kkm_zone_id            = module.route_53_zone.kkm_zone_id
  domain_name            = var.domain_name
}







