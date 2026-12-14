output "cloudwatch_log_group_name" {
  description = "Container log group name."
  value       = aws_cloudwatch_log_group.containers.name
}

output "cloudwatch_log_group_arn" {
  description = "Container log group ARN."
  value       = aws_cloudwatch_log_group.containers.arn
}

output "fluent_bit_role_arn" {
  description = "Fluent Bit IRSA role ARN."
  value       = aws_iam_role.fluent_bit.arn
}

output "fluent_bit_policy_arn" {
  description = "Fluent Bit CloudWatch policy ARN."
  value       = aws_iam_policy.fluent_bit_logs.arn
}