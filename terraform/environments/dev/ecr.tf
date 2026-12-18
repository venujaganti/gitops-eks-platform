module "ecr" {
  source = "../../modules/ecr"

  project_name = var.project_name
  environment  = var.environment

  repository_names = [
    "frontend",
    "backend",
    "worker"
  ]

  image_tag_mutability = "IMMUTABLE"
  scan_on_push         = true

  encryption_type = "AES256"

  untagged_image_retention_days = 14
  tagged_image_keep_count       = 30

  tags = var.common_tags
}

# Grant the existing GitLab deployment role permission to push
# images to this project's ECR repositories.
#
# The role ARN is exported by the Phase 4 IAM module.

data "aws_iam_policy_document" "gitlab_ecr_push" {
  statement {
    sid       = "ECRAuthorization"
    effect    = "Allow"
    actions   = ["ecr:GetAuthorizationToken"]
    resources = ["*"]
  }

  statement {
    sid    = "ECRPushImages"
    effect = "Allow"

    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:CompleteLayerUpload",
      "ecr:InitiateLayerUpload",
      "ecr:PutImage",
      "ecr:UploadLayerPart",
      "ecr:DescribeImages",
      "ecr:DescribeRepositories",
      "ecr:ListImages"
    ]

    resources = values(module.ecr.repository_arns)
  }
}

resource "aws_iam_role_policy" "gitlab_ecr_push" {
  name   = "${var.project_name}-${var.environment}-ecr-push"
  role   = element(reverse(split("/", module.iam.gitlab_deploy_role_arn)), 0)
  policy = data.aws_iam_policy_document.gitlab_ecr_push.json
}

resource "aws_iam_role_policy" "ec2_ecr_push" {
  count  = var.enable_ec2 ? 1 : 0
  name   = "${var.project_name}-${var.environment}-ec2-ecr-push"
  role   = element(reverse(split("/", module.ec2.iam_role_arn)), 0)
  policy = data.aws_iam_policy_document.gitlab_ecr_push.json
}
