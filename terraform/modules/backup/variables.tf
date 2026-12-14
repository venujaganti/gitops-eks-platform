variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "eks_cluster_arn" {
  description = "EKS cluster ARN to protect."
  type        = string
}

variable "backup_retention_days" {
  description = "Number of days to retain backups."
  type        = number
  default     = 14

  validation {
    condition     = var.backup_retention_days >= 1
    error_message = "Backup retention must be at least one day."
  }
}

variable "backup_schedule" {
  description = "AWS Backup cron schedule."
  type        = string
  default     = "cron(0 18 * * ? *)"
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
  default     = {}
}