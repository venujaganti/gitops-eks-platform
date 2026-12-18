variable "eks_cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "gitops-eks-dev"
}

variable "eks_cluster_version" {
  description = "Kubernetes version supported by EKS."
  type        = string
  default     = "1.34"
}

variable "eks_public_access_cidrs" {
  description = "Approved CIDR ranges for public EKS API access."
  type        = list(string)
  default     = ["127.0.0.1/32"]

  validation {
    condition = (
      length(var.eks_public_access_cidrs) > 0 &&
      alltrue([
        for cidr in var.eks_public_access_cidrs :
        can(cidrhost(cidr, 0)) && cidr != "0.0.0.0/0"
      ])
    )
    error_message = "Provide at least one valid, restricted IPv4 CIDR for the public EKS API."
  }
}

variable "eks_cluster_log_types" {
  description = "EKS control-plane logging types."
  type        = list(string)
  default     = []
}

variable "eks_enable_secrets_encryption" {
  description = "Enable KMS encryption for Kubernetes secrets."
  type        = bool
  default     = false
}

variable "kms_key_arn" {
  description = "Phase 4 KMS key ARN."
  type        = string
  default     = null
  nullable    = true
}

variable "eks_node_instance_types" {
  description = "EKS worker node instance types."
  type        = list(string)
  default     = ["t3.small"]
}

variable "eks_admin_user_arn" {
  description = "Optional IAM user, IAM role, or account-root ARN allowed to assume the Terraform-created EKS administrator role. Defaults to the current AWS account root."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition = (
      var.eks_admin_user_arn == null ||
      can(regex("^arn:aws(-[a-z]+)*:iam::[0-9]{12}:(user|role)/.+$", var.eks_admin_user_arn)) ||
      can(regex("^arn:aws(-[a-z]+)*:iam::[0-9]{12}:root$", var.eks_admin_user_arn))
    )
    error_message = "Use a valid IAM user ARN, IAM role ARN, or account-root ARN."
  }
}
