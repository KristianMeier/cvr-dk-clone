resource "aws_autoscaling_policy" "dev_node_scale_down" {
  name                   = "scale-down"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.dev_node_asg.name
}

resource "aws_autoscaling_policy" "dev_node_scale_up" {
  name                   = "scale-up"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.dev_node_asg.name
}

resource "aws_autoscaling_group" "dev_node_asg" {
  name                = "dev-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [var.mtc_public_subnet_id, var.mtc_public_subnet_2_id]
  target_group_arns   = [var.target_group_backend_arn, var.target_group_frontend_arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300
  force_delete              = true

  launch_template {
    id      = var.launch_template_id
    version = "$Latest"
  }
}