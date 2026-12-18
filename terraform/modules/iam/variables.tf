
variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "gitlab_oidc_provider_arn" {
  description = "Existing account-level GitLab OIDC provider ARN."
  type        = string
}

variable "gitlab_oidc_url" {
  description = "GitLab OIDC issuer."
  type        = string
  default     = "https://gitlab.com"
}

variable "gitlab_project_path" {
  description = "Exact GitLab namespace/project path."
  type        = string

  validation {
    condition     = length(trimspace(var.gitlab_project_path)) > 0
    error_message = "GitLab project path cannot be empty."
  }
}

variable "gitlab_protected_branch" {
  description = "Protected branch allowed to assume deployment role."
  type        = string
  default     = "master"
}

variable "gitlab_plan_branch" {
  description = "Branch allowed to assume planning role."
  type        = string
  default     = "master"
}

variable "enable_gitlab_deploy_role" {
  description = "Create the GitLab deployment IAM role."
  type        = bool
  default     = true
}

variable "enable_gitlab_plan_role" {
  description = "Create the GitLab plan IAM role."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default     = {}
}

variable "eks_admin_user_arn" {
  description = "IAM user, IAM role, or account root allowed to assume the EKS administrator role."
  type        = string
}
variable "cluster_name" {
  description = "EKS cluster name used to scope administrator API permissions."
  type        = string
}

variable "aws_region" {
  description = "AWS region containing the EKS cluster."
  type        = string
}
