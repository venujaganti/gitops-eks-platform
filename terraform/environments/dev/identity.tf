
module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment

  gitlab_oidc_provider_arn = var.gitlab_oidc_provider_arn

  gitlab_oidc_url = "https://gitlab.com"

  gitlab_project_path = var.gitlab_project_path

  eks_admin_user_arn = "arn:aws:iam::717952410973:user/eks-cli-admin"

  gitlab_plan_branch = var.gitlab_plan_branch

  gitlab_protected_branch = var.gitlab_protected_branch

  enable_gitlab_plan_role   = true
  enable_gitlab_deploy_role = true

  gitlab_plan_policy_json   = null
  gitlab_deploy_policy_json = null

  tags = local.common_tags
}
