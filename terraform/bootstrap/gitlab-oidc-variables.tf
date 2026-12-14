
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

variable "gitlab_oidc_thumbprints" {
  description = "Trusted CA thumbprints for GitLab OIDC."
  type        = list(string)

  validation {
    condition = (
      length(var.gitlab_oidc_thumbprints) > 0 &&
      alltrue([
        for fingerprint in var.gitlab_oidc_thumbprints :
        can(regex("^[0-9a-fA-F]{40}$", fingerprint))
      ])
    )
    error_message = "Provide at least one valid 40-character SHA-1 certificate thumbprint."
  }
}
