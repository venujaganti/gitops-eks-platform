
variable "gitlab_oidc_url" {
  description = "GitLab OIDC issuer URL."
  type        = string
  default     = "https://gitlab.com"
}

variable "gitlab_oidc_audience" {
  description = "Expected GitLab OIDC token audience."
  type        = string
  default     = "sts.amazonaws.com"
}

