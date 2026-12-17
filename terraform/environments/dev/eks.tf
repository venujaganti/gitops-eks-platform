
module "eks" {
  source = "../../modules/eks"

  # Project configuration
  project_name = var.project_name
  environment  = var.environment

  # EKS cluster configuration
  cluster_name    = var.eks_cluster_name
  cluster_version = var.eks_cluster_version

  # Networking configuration
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids

  # IAM configuration
  cluster_role_arn = module.iam.eks_cluster_role_arn
  node_role_arn    = module.iam.eks_node_role_arn

  # Security group configuration
  cluster_security_group_ids = [
    module.security.eks_cluster_security_group_id
  ]

  # EKS API endpoint access
  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true
  cluster_public_access_cidrs     = var.eks_public_access_cidrs

  # EKS control plane logging
  enabled_cluster_log_types = var.eks_cluster_log_types

  # KMS encryption configuration
  enable_cluster_encryption = var.eks_enable_secrets_encryption
  kms_key_arn               = var.kms_key_arn

  # EKS managed node group configuration
  node_group_name     = "general"
  node_instance_types = var.eks_node_instance_types
  node_capacity_type  = "ON_DEMAND"

  node_min_size     = 1
  node_desired_size = 1
  node_max_size     = 2
  node_disk_size    = 20

  # Kubernetes node labels
  node_labels = {
    environment = var.environment
    project     = var.project_name
  }

  # EKS administrator access
  cluster_admin_role_arn = module.iam.eks_admin_role_arn

  # EKS OIDC configuration
  eks_oidc_thumbprint = var.eks_oidc_thumbprint

  # Common resource tags
  tags = var.common_tags

  # Module dependencies
  depends_on = [
    module.iam,
    module.security,
    module.networking
  ]
}
