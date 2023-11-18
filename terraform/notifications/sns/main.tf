resource "aws_sns_topic" "cpu_alarm_topic" {
  name         = "cpu-alarm-topic-${var.prod-resource}"
  display_name = "CPU Alarm Topic"
}

resource "aws_sns_topic_subscription" "cpu_alarm_email_subscription" {
  topic_arn = aws_sns_topic.cpu_alarm_topic.arn
  protocol  = "email"
  endpoint  = data.aws_ssm_parameter.notification_email
}

resource "aws_sns_topic" "cpu_ok_topic" {
  name = "cpu-ok-topic"
}

resource "aws_sns_topic_subscription" "cpu_ok_email_subscription" {
  topic_arn = aws_sns_topic.cpu_ok_topic.arn
  protocol  = "email"
  endpoint  = data.aws_ssm_parameter.notification_email
}

resource "aws_sns_topic" "cpu_insufficient_data_topic" {
  name = "cpu-insufficient-data-topic-${var.prod-resource}"
}

resource "aws_sns_topic_subscription" "cpu_insufficient_data_email_subscription" {
  topic_arn = aws_sns_topic.cpu_insufficient_data_topic.arn
  protocol  = "email"
  endpoint  = data.aws_ssm_parameter.notification_email
}