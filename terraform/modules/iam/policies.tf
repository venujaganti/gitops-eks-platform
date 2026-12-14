
variable "gitlab_plan_policy_json" {
  description = "Optional least-privilege IAM policy for Terraform planning."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition = (
      var.gitlab_plan_policy_json == null ||
      can(jsondecode(var.gitlab_plan_policy_json))
    )
    error_message = "GitLab plan policy must be valid JSON."
  }
}

variable "gitlab_deploy_policy_json" {
  description = "Optional least-privilege IAM policy for approved deployments."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition = (
      var.gitlab_deploy_policy_json == null ||
      can(jsondecode(var.gitlab_deploy_policy_json))
    )
    error_message = "GitLab deploy policy must be valid JSON."
  }
}

resource "aws_iam_role_policy" "gitlab_plan" {
  count = (
    var.enable_gitlab_plan_role &&
    var.gitlab_plan_policy_json != null
  ) ? 1 : 0

  name = "${var.project_name}-${var.environment}-plan-policy"

  role   = aws_iam_role.gitlab_plan[0].id
  policy = var.gitlab_plan_policy_json
}

resource "aws_iam_role_policy" "gitlab_deploy" {
  count = (
    var.enable_gitlab_deploy_role &&
    var.gitlab_deploy_policy_json != null
  ) ? 1 : 0

  name = "${var.project_name}-${var.environment}-deploy-policy"

  role   = aws_iam_role.gitlab_deploy[0].id
  policy = var.gitlab_deploy_policy_json
}
