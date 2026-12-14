
locals {
  gitlab_oidc_host = trimprefix(
    var.gitlab_oidc_url,
    "https://"
  )

  gitlab_plan_subject = "project:${var.gitlab_project_path}:ref_type:branch:ref:${var.gitlab_plan_branch}"

  gitlab_deploy_subject = "project:${var.gitlab_project_path}:ref_type:branch:ref:${var.gitlab_protected_branch}"
}

resource "aws_iam_role" "gitlab_plan" {
  count = var.enable_gitlab_plan_role ? 1 : 0

  name = "${var.project_name}-${var.environment}-gitlab-plan"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Federated = var.gitlab_oidc_provider_arn
      }

      Action = "sts:AssumeRoleWithWebIdentity"

      Condition = {
        StringEquals = {
          "${local.gitlab_oidc_host}:aud" = "sts.amazonaws.com"
          "${local.gitlab_oidc_host}:sub" = local.gitlab_plan_subject
        }
      }
    }]
  })

  tags = var.tags
}

resource "aws_iam_role" "gitlab_deploy" {
  count = var.enable_gitlab_deploy_role ? 1 : 0

  name = "${var.project_name}-${var.environment}-gitlab-deploy"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Federated = var.gitlab_oidc_provider_arn
      }

      Action = "sts:AssumeRoleWithWebIdentity"

      Condition = {
        StringEquals = {
          "${local.gitlab_oidc_host}:aud" = "sts.amazonaws.com"
          "${local.gitlab_oidc_host}:sub" = local.gitlab_deploy_subject
        }
      }
    }]
  })

  tags = var.tags
}
