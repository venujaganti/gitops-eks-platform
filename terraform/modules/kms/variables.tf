
variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment."
  type        = string
}

variable "deletion_window_days" {
  description = "KMS key deletion waiting period."
  type        = number
  default     = 30

  validation {
    condition = (
      var.deletion_window_days >= 7 &&
      var.deletion_window_days <= 30
    )
    error_message = "KMS deletion window must be 7 to 30 days."
  }
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default     = {}
}
