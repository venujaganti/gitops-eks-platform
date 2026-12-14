resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn
  version  = var.cluster_version

  vpc_config {
    subnet_ids              = var.private_subnet_ids
    security_group_ids      = var.cluster_security_group_ids
    endpoint_private_access = var.cluster_endpoint_private_access
    endpoint_public_access  = var.cluster_endpoint_public_access
    public_access_cidrs     = var.cluster_public_access_cidrs
  }

  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = false
  }

  dynamic "encryption_config" {
    for_each = var.enable_cluster_encryption ? [1] : []

    content {
      provider {
        key_arn = var.kms_key_arn
      }

      resources = ["secrets"]
    }
  }

  enabled_cluster_log_types = var.enabled_cluster_log_types

  tags = merge(var.tags, {
    Name        = var.cluster_name
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  })

  lifecycle {
    prevent_destroy = false

    precondition {
      condition = (
        !var.enable_cluster_encryption ||
        try(length(trimspace(var.kms_key_arn)) > 0, false)
      )
      error_message = "A valid KMS key ARN is required when cluster encryption is enabled."
    }

    precondition {
      condition = (
        !var.cluster_endpoint_public_access ||
        length(var.cluster_public_access_cidrs) > 0
      )
      error_message = "Provide restricted CIDR ranges when public endpoint access is enabled."
    }
  }
}