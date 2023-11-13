resource "aws_lb_target_group" "frontend" {
  name     = "${var.env_name}-frontend-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

resource "aws_lb_target_group" "backend" {
  name     = "${var.env_name}-backend-tg"
  port     = 4000
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}