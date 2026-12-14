
variable "gitlab_oidc_provider_arn" {
  description = "GitLab OIDC provider ARN created by bootstrap."
  type        = string

  validation {
    condition = can(regex(
      "^arn:[^:]+:iam::[0-9]{12}:oidc-provider/",
      var.gitlab_oidc_provider_arn
    ))
    error_message = "Provide a valid GitLab OIDC provider ARN."
  }
}

variable "gitlab_project_path" {
  description = "Exact GitLab namespace/project path."
  type        = string

  validation {
    condition     = length(trimspace(var.gitlab_project_path)) > 0
    error_message = "GitLab project path cannot be empty."
  }
}

variable "gitlab_plan_branch" {
  description = "Branch authorized for planning."
  type        = string
  default     = "main"
}

variable "gitlab_protected_branch" {
  description = "Protected deployment branch."
  type        = string
  default     = "main"
}
