variable "project_name" {
  description = "Project identifier."
  type        = string
  default     = "gitops-eks-platform"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must contain lowercase letters, numbers, and hyphens only."
  }
}

variable "aws_region" {
  description = "AWS deployment region."
  type        = string
  default     = "ap-south-1"
}

variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state."
  type        = string

  validation {
    condition = (
      length(var.state_bucket_name) >= 3 &&
      length(var.state_bucket_name) <= 63 &&
      can(regex("^[a-z0-9][a-z0-9.-]*[a-z0-9]$", var.state_bucket_name))
    )
    error_message = "Provide a valid S3 bucket name between 3 and 63 characters."
  }
}

variable "force_destroy" {
  description = "Allow bucket destruction when it contains objects."
  type        = bool
  default     = false
}
