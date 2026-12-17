
resource "aws_iam_role" "eks_admin" {
  name = "EKSAdminRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          AWS = var.eks_admin_user_arn
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role_policy" "eks_describe_cluster" {
  name = "EKSDescribeCluster"
  role = aws_iam_role.eks_admin.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "eks:DescribeCluster"
        ]
        Resource = "arn:aws:eks:ap-south-1:717952410973:cluster/gitops-eks-dev"
      }
    ]
  })
}


resource "aws_iam_role_policy" "eks_list_addons" {
  name = "EKSListAddons"
  role = aws_iam_role.eks_admin.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "eks:ListAddons"
        ]
        Resource = "arn:aws:eks:ap-south-1:717952410973:cluster/gitops-eks-dev"
      }
    ]
  })
}