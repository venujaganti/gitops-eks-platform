module "eks" {
  source = "../../modules/eks"

  project_name = var.project_name
  environment  = var.environment

  cluster_name    = var.eks_cluster_name
  cluster_version = var.eks_cluster_version

  # Networking module outputs from Phase 3
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids

  # IAM module outputs from Phase 4
  cluster_role_arn = module.iam.eks_cluster_role_arn
  node_role_arn    = module.iam.eks_node_role_arn

  # Security module output from Phase 4
  cluster_security_group_ids = [
    module.security.eks_cluster_security_group_id
  ]

  # API access
  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true
  cluster_public_access_cidrs     = var.eks_public_access_cidrs

  # Control-plane logging is configurable to manage cost.
  enabled_cluster_log_types = var.eks_cluster_log_types

  # Optional KMS encryption from Phase 4
  enable_cluster_encryption = var.eks_enable_secrets_encryption
  kms_key_arn               = var.kms_key_arn

  # Development node group
  node_group_name     = "general"
  node_instance_types = var.eks_node_instance_types
  node_capacity_type  = "ON_DEMAND"

  node_min_size     = 1
  node_desired_size = 1
  node_max_size     = 2
  node_disk_size    = 20

  node_labels = {
    environment = var.environment
    project     = var.project_name
  }

  # Administrator access entry
  cluster_admin_role_arn = var.eks_admin_role_arn

  eks_oidc_thumbprint = var.eks_oidc_thumbprint

  tags = var.common_tags

  # Ensure IAM policies and network security rules are ready before EKS creation.
  depends_on = [
    module.iam,
    module.security,
    module.networking
  ]
}
