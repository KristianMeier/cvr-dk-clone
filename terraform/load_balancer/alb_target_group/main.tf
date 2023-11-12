resource "aws_lb_target_group" "front_end" {
  name     = "tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

resource "aws_lb_target_group" "backend" {
  name     = "tg"
  port     = 4000
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}