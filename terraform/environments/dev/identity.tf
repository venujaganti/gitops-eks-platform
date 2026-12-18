

data "aws_caller_identity" "current" {}

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment

  gitlab_oidc_provider_arn = var.gitlab_oidc_provider_arn

  gitlab_oidc_url = "https://gitlab.com"

  gitlab_project_path = var.gitlab_project_path

  eks_admin_user_arn = coalesce(var.eks_admin_user_arn, "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root")
  cluster_name       = var.eks_cluster_name
  aws_region         = var.aws_region

  gitlab_plan_branch = var.gitlab_plan_branch

  gitlab_protected_branch = var.gitlab_protected_branch

  enable_gitlab_plan_role   = true
  enable_gitlab_deploy_role = true

  gitlab_plan_policy_json   = data.aws_iam_policy_document.gitlab_terraform_plan.json
  gitlab_deploy_policy_json = null

  tags = local.common_tags
}

data "aws_iam_policy_document" "gitlab_terraform_plan" {
  statement {
    sid    = "DescribeInfrastructure"
    effect = "Allow"
    actions = [
      "ec2:Describe*",
      "eks:Describe*",
      "eks:List*",
      "ecr:Describe*",
      "ecr:Get*",
      "ecr:List*",
      "iam:Get*",
      "iam:List*",
      "kms:Describe*",
      "kms:Get*",
      "kms:List*",
      "cloudtrail:Describe*",
      "cloudtrail:Get*",
      "cloudtrail:List*",
      "backup:Describe*",
      "backup:Get*",
      "backup:List*",
      "logs:Describe*",
      "logs:Get*",
      "autoscaling:Describe*",
      "elasticloadbalancing:Describe*",
      "sts:GetCallerIdentity"
    ]
    resources = ["*"]
  }

  statement {
    sid    = "ReadTerraformStateBucket"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:ListBucket"
    ]
    resources = ["arn:aws:s3:::gitops-eks-platform-tfstate-20261211-84729"]
  }

  statement {
    sid    = "ReadCloudTrailBucketConfiguration"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:GetBucketAcl",
      "s3:GetBucketPolicy",
      "s3:GetBucketVersioning",
      "s3:GetEncryptionConfiguration",
      "s3:GetLifecycleConfiguration",
      "s3:GetBucketOwnershipControls",
      "s3:GetBucketPublicAccessBlock",
      "s3:ListBucket"
    ]
    resources = [
      "arn:aws:s3:::${var.project_name}-${var.environment}-${data.aws_caller_identity.current.account_id}-cloudtrail"
    ]
  }

  statement {
    sid    = "ReadAndLockDevState"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]
    resources = [
      "arn:aws:s3:::gitops-eks-platform-tfstate-20261211-84729/gitops-eks-platform/dev/terraform.tfstate",
      "arn:aws:s3:::gitops-eks-platform-tfstate-20261211-84729/gitops-eks-platform/dev/terraform.tfstate.tflock"
    ]
  }
}
