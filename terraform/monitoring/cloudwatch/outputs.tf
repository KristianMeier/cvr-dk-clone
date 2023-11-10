output "dev_asg_high_cpu_alarm" {
  description = "CloudWatch Metric Alarm for high CPU usage in the dev_node_asg Auto Scaling Group"
  value       = aws_cloudwatch_metric_alarm.dev_asg_high_cpu
}

output "cpu_high_alarm" {
  description = "CloudWatch Metric Alarm for when CPU usage is high"
  value       = aws_cloudwatch_metric_alarm.cpu_high
}

output "cpu_low_alarm" {
  description = "CloudWatch Metric Alarm for when CPU usage is low"
  value       = aws_cloudwatch_metric_alarm.cpu_low
}

