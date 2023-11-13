resource "aws_autoscaling_policy" "scale_down" {
  name                   = "${var.env_name}-scale-down-policy"
  scaling_adjustment     = -1
  adjustment_type        = var.adjustment_type
  cooldown               = var.cooldown
  autoscaling_group_name = aws_autoscaling_group.asg.name
}

resource "aws_autoscaling_policy" "scale_up" {
  name                   = "${var.env_name}-scale-up-policy"
  scaling_adjustment     = 1
  adjustment_type        = var.adjustment_type
  cooldown               = var.cooldown
  autoscaling_group_name = aws_autoscaling_group.asg.name
}

resource "aws_autoscaling_group" "asg" {
  name                = "${var.env_name}-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [var.public_subnet_id, var.public_subnet_2_id]
  target_group_arns   = [var.target_group_backend_arn, var.target_group_frontend_arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300
  force_delete              = true

  launch_template {
    id      = var.launch_template_id
    version = "$Latest"
  }
}