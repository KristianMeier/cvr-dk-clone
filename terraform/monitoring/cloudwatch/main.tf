resource "aws_cloudwatch_metric_alarm" "asg_high_cpu" {
  alarm_name                = "${var.env_name}-asg-high-cpu"
  comparison_operator       = "GreaterThanThreshold"
  evaluation_periods        = "2"
  metric_name               = "CPUUtilization"
  namespace                 = "AWS/EC2"
  period                    = "300"
  statistic                 = "Average"
  threshold                 = "85"
  alarm_description         = "Monitors high CPU usage for EC2 instances in the asg Auto Scaling Group"
  alarm_actions             = [var.sns_topic_alarm_arn]
  ok_actions                = [var.sns_cpu_ok_arn]
  insufficient_data_actions = [var.sns_insufficient_data_arn]

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
}

resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = "${var.env_name}-cpu-usage-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "70"
  alarm_description   = "This metric triggers when CPU usage is above 70% for 10 minutes"

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  alarm_actions = [var.asg_scale_up_policy_arn]
}

resource "aws_cloudwatch_metric_alarm" "cpu_low" {
  alarm_name          = "${var.env_name}-cpu-usage-low"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "40"
  alarm_description   = "This metric triggers when CPU usage is below 40% for 10 minutes"

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  alarm_actions = [var.asg_scale_down_policy_arn]
}
  