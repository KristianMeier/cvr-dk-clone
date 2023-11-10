output "dev_cpu_alarm_topic" {
  description = "The SNS topic for CPU alarms in the development environment"
  value       = aws_sns_topic.dev_cpu_alarm_topic
}

output "cpu_alarm_email_subscription" {
  description = "The email subscription for CPU alarm notifications"
  value       = aws_sns_topic_subscription.cpu_alarm_email_subscription
}

output "dev_cpu_ok_topic" {
  description = "The SNS topic for CPU OK status in the development environment"
  value       = aws_sns_topic.dev_cpu_ok_topic
}

output "dev_cpu_ok_email_subscription" {
  description = "The email subscription for CPU OK status notifications"
  value       = aws_sns_topic_subscription.dev_cpu_ok_email_subscription
}

output "dev_cpu_insufficient_data_topic" {
  description = "The SNS topic for CPU insufficient data alerts in the development environment"
  value       = aws_sns_topic.dev_cpu_insufficient_data_topic
}

output "dev_cpu_insufficient_data_email_subscription" {
  description = "The email subscription for CPU insufficient data alerts"
  value       = aws_sns_topic_subscription.dev_cpu_insufficient_data_email_subscription
}
