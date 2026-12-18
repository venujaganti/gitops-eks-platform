
variable "gitlab_oidc_provider_arn" {
  description = "Existing AWS IAM GitLab OIDC provider ARN."
  type        = string
  default     = "arn:aws:iam::717952410973:oidc-provider/gitlab.com"

  validation {
    condition = can(regex(
      "^arn:aws(-[a-z]+)*:iam::[0-9]{12}:oidc-provider/gitlab\\.com$",
      var.gitlab_oidc_provider_arn
    ))
    error_message = "Provide a valid GitLab.com OIDC provider ARN."
  }
}

variable "gitlab_project_path" {
  description = "GitLab namespace and project path."
  type        = string
  default     = "venujaganti/gitops-eks-platform"

  validation {
    condition     = length(trimspace(var.gitlab_project_path)) > 0
    error_message = "GitLab project path cannot be empty."
  }
}

variable "gitlab_plan_branch" {
  description = "Branch authorized for planning."
  type        = string
  default     = "master"
}

variable "gitlab_protected_branch" {
  description = "Protected deployment branch."
  type        = string
  default     = "master"
}
