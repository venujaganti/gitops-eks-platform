resource "aws_backup_vault" "eks" {
  name = "${var.project_name}-${var.environment}-eks-backup"

  tags = var.tags
}

resource "aws_backup_plan" "eks" {
  name = "${var.project_name}-${var.environment}-eks-daily"

  rule {
    rule_name         = "daily-eks-backup"
    target_vault_name = aws_backup_vault.eks.name
    schedule          = var.backup_schedule
    start_window      = 60
    completion_window = 180

    lifecycle {
      delete_after = var.backup_retention_days
    }

    recovery_point_tags = merge(var.tags, {
      BackupType = "EKS-Daily"
    })
  }

  tags = var.tags
}

resource "aws_backup_selection" "eks" {
  name         = "${var.project_name}-${var.environment}-eks-selection"
  plan_id      = aws_backup_plan.eks.id
  iam_role_arn = aws_iam_role.backup.arn

  resources = [
    var.eks_cluster_arn
  ]

  depends_on = [
    aws_iam_role_policy_attachment.backup
  ]
}