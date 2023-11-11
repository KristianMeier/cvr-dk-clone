resource "aws_lb" "alb" {
  name                       = "dev-alb"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [var.security_group_id]
  enable_deletion_protection = false
  subnets                    = [var.mtc_public_subnet_id, var.mtc_public_subnet_2_id]
  enable_http2               = true
}