variable "eks_cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "gitops-eks-dev"
}

variable "eks_cluster_version" {
  description = "Kubernetes version supported by EKS."
  type        = string
}











variable "eks_admin_role_arn" {
  description = "IAM role ARN that should receive cluster administrator access."
  type        = string
}

variable "eks_oidc_thumbprint" {
  description = "Verified EKS OIDC certificate SHA-1 thumbprint."
  type        = string

  validation {
    condition     = can(regex("^[A-Fa-f0-9]{40}$", var.eks_oidc_thumbprint))
    error_message = "Provide a verified 40-character hexadecimal thumbprint."
  }
}

variable "eks_public_access_cidrs" {
  description = "Approved CIDR ranges for public EKS API access."
  type        = list(string)
  default     = ["127.0.0.1/32"]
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
  default     = ["t3.medium"]
}
