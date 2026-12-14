variable "project_name" {
  description = "Project name used in ECR repository names."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,30}$", var.project_name))
    error_message = "Use lowercase letters, numbers and hyphens; length must be 2-31 characters."
  }
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "Environment must be dev, staging or production."
  }
}

variable "repository_names" {
  description = "Application repository names."
  type        = set(string)

  default = [
    "frontend",
    "backend",
    "worker"
  ]

  validation {
    condition = (
      length(var.repository_names) > 0 &&
      alltrue([
        for name in var.repository_names :
        can(regex("^[a-z0-9]+([._/-][a-z0-9]+)*$", name))
      ])
    )
    error_message = "Repository names must be valid lowercase ECR repository names."
  }
}

variable "image_tag_mutability" {
  description = "Whether image tags can be overwritten."
  type        = string
  default     = "IMMUTABLE"

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "Use MUTABLE or IMMUTABLE."
  }
}

variable "scan_on_push" {
  description = "Scan images when they are pushed."
  type        = bool
  default     = true
}

variable "untagged_image_retention_days" {
  description = "Days to retain untagged images."
  type        = number
  default     = 14

  validation {
    condition     = var.untagged_image_retention_days >= 1
    error_message = "Retention must be at least one day."
  }
}

variable "tagged_image_keep_count" {
  description = "Number of tagged images to retain per repository."
  type        = number
  default     = 30

  validation {
    condition     = var.tagged_image_keep_count >= 1
    error_message = "Keep count must be at least one."
  }
}

variable "encryption_type" {
  description = "ECR encryption type."
  type        = string
  default     = "AES256"

  validation {
    condition     = contains(["AES256", "KMS"], var.encryption_type)
    error_message = "Encryption type must be AES256 or KMS."
  }
}

variable "kms_key_arn" {
  description = "KMS key ARN, required when encryption_type is KMS."
  type        = string
  default     = null
  nullable    = true
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}