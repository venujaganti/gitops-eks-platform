
variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "log_retention_days" {
  description = "CloudTrail log retention period."
  type        = number
  default     = 365

  validation {
    condition     = var.log_retention_days >= 90
    error_message = "CloudTrail retention must be at least 90 days."
  }
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}
