data "aws_caller_identity" "current" {}

resource "aws_iam_role" "eks_admin" {
  name = "${var.project_name}-${var.environment}-eks-admin"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        AWS = var.eks_admin_user_arn
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy" "eks_describe_cluster" {
  name = "${var.project_name}-${var.environment}-eks-describe"
  role = aws_iam_role.eks_admin.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = ["eks:DescribeCluster", "eks:ListAddons"]
      Resource = "arn:aws:eks:${var.aws_region}:${data.aws_caller_identity.current.account_id}:cluster/${var.cluster_name}"
    }]
  })
}

resource "aws_iam_user_policy" "eks_admin_assume_role" {
  count = can(regex("^arn:aws(-[a-z]+)*:iam::[0-9]{12}:user/.+$", var.eks_admin_user_arn)) ? 1 : 0

  name = "${var.project_name}-${var.environment}-assume-eks-admin"
  user = element(reverse(split("/", var.eks_admin_user_arn)), 0)

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["sts:AssumeRole"]
      Resource = aws_iam_role.eks_admin.arn
    }]
  })
}
