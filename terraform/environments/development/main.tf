terraform {
  cloud {
    organization = "krme-org"

    workspaces {
      name = "kkm-terraform-development"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

# Compute
module "lambda" {
  source                    = "./compute/lambda"
  api_gateway_execution_arn = module.api_gateway.api_gatewau_execution_arn
}

module "launch_template" {
  source                    = "./compute/launch_template"
  key_pair_name             = module.key_pair.key_pair_name
  security_group_id         = module.security_group.security_group_id
  iam_instance_profile_name = module.dynamo_db.aws_iam_instance_profile.ec2_profile.name
}

module "asg" {
  source                    = "./compute/asg"
  mtc_public_subnet_id      = module.subnet.mtc_public_subnet_id
  mtc_public_subnet_2_id    = module.subnet.mtc_public_subnet_2_id
  target_group_backend_arn  = module.alb_target_group.aws_lb_target_group.backend.arn
  target_group_frontend_arn = module.alb_target_group.aws_lb_target_group.front_end.arn
  launch_template_id        = module.launch_template.aws_launch_template.dev_node_lt.id
}