output "backup_vault_name" {
  description = "AWS Backup vault name."
  value       = aws_backup_vault.eks.name
}

output "backup_plan_id" {
  description = "AWS Backup plan ID."
  value       = aws_backup_plan.eks.id
}

output "backup_role_arn" {
  description = "AWS Backup service role ARN."
  value       = aws_iam_role.backup.arn
}

output "backup_selection_id" {
  description = "AWS Backup resource selection ID."
  value       = aws_backup_selection.eks.id
}