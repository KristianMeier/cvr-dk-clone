output "vpc_flow_logs_role" {
  description = "The IAM role for VPC flow logs"
  value       = aws_iam_role.vpc_flow_logs_role
}

output "vpc_flow_logs_policy" {
  description = "The IAM policy for VPC flow logs"
  value       = aws_iam_policy.vpc_flow_logs_policy
}

output "vpc_flow_logs_policy_attachment" {
  description = "The IAM role policy attachment for VPC flow logs"
  value       = aws_iam_role_policy_attachment.vpc_flow_logs_policy_attach
}

output "vpc_all_traffic_flow_log" {
  description = "The VPC flow log for all traffic"
  value       = aws_flow_log.vpc_all_traffic_flow_log
}
