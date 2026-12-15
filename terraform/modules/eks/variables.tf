variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "Environment must be dev, staging or production."
  }
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version for EKS."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID from the networking module."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for EKS nodes and control-plane networking."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "EKS requires at least two private subnet IDs in distinct Availability Zones."
  }
}

variable "cluster_role_arn" {
  description = "EKS cluster IAM role ARN from Phase 4."
  type        = string
}

variable "node_role_arn" {
  description = "EKS node IAM role ARN from Phase 4."
  type        = string
}

variable "cluster_security_group_ids" {
  description = "Additional security groups for the EKS cluster."
  type        = list(string)
  default     = []
}

variable "cluster_endpoint_public_access" {
  description = "Enable public Kubernetes API endpoint."
  type        = bool
  default     = true
}

variable "cluster_endpoint_private_access" {
  description = "Enable private Kubernetes API endpoint."
  type        = bool
  default     = true
}

variable "cluster_public_access_cidrs" {
  description = "CIDR ranges allowed to access the public Kubernetes API."
  type        = list(string)
  default     = ["127.0.0.1/32"]
}

variable "enabled_cluster_log_types" {
  description = "EKS control-plane log types."
  type        = list(string)
  default     = []
}

variable "enable_cluster_encryption" {
  description = "Enable KMS encryption for Kubernetes secrets."
  type        = bool
  default     = false
}

variable "kms_key_arn" {
  description = "KMS key ARN from Phase 4, required when encryption is enabled."
  type        = string
  default     = null
  nullable    = true
}

variable "node_instance_types" {
  description = "EC2 instance types for managed nodes."
  type        = list(string)
  default     = ["m7i-flex.large"]
}

variable "node_capacity_type" {
  description = "Managed node capacity type."
  type        = string
  default     = "ON_DEMAND"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.node_capacity_type)
    error_message = "Capacity type must be ON_DEMAND or SPOT."
  }
}

variable "node_desired_size" {
  description = "Desired number of worker nodes."
  type        = number
  default     = 1
}

variable "node_min_size" {
  description = "Minimum worker nodes."
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum worker nodes."
  type        = number
  default     = 2
}

variable "node_disk_size" {
  description = "Node root volume size in GiB."
  type        = number
  default     = 20
}

variable "node_labels" {
  description = "Kubernetes labels applied to nodes."
  type        = map(string)
  default     = {}
}

variable "node_group_name" {
  description = "Managed node group name."
  type        = string
  default     = "general"
}

variable "cluster_admin_role_arn" {
<<<<<<< HEAD
  description = "IAM role ARN for EKS administrator access"
=======
  description = "IAM role ARN for EKS cluster administrator"
>>>>>>> 00b43f61988ba660f2ddc8cd71bcaf0fa79d0b80
  type        = string
}

variable "cluster_admin_policy_arn" {
  description = "EKS access policy ARN for administrator access."
  type        = string
  default     = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default     = {}
}

variable "eks_oidc_thumbprint" {
  description = "Verified SHA-1 thumbprint for the EKS OIDC issuer certificate."
  type        = string

  validation {
    condition     = can(regex("^[A-Fa-f0-9]{40}$", var.eks_oidc_thumbprint))
    error_message = "Provide a verified 40-character hexadecimal SHA-1 thumbprint."
  }
}