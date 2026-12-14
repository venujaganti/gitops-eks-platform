
data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

resource "aws_kms_key" "platform" {
  description = "${var.project_name}-${var.environment}-platform-key"

  key_usage                = "ENCRYPT_DECRYPT"
  customer_master_key_spec = "SYMMETRIC_DEFAULT"

  enable_key_rotation = true

  deletion_window_in_days = var.deletion_window_days

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "EnableAccountIAMPermissions"
        Effect = "Allow"

        Principal = {
          AWS = "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"
        }

        Action   = "kms:*"
        Resource = "*"
      }
    ]
  })

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-kms"
  })

  lifecycle {
    prevent_destroy = false
  }
}

resource "aws_kms_alias" "platform" {
  name          = "alias/${var.project_name}-${var.environment}"
  target_key_id = aws_kms_key.platform.key_id
}
