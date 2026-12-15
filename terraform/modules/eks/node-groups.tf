resource "aws_eks_node_group" "this" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-${var.node_group_name}"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.private_subnet_ids

  instance_types = var.node_instance_types
  capacity_type  = var.node_capacity_type
  disk_size      = var.node_disk_size

  scaling_config {
    desired_size = var.node_desired_size
    min_size     = var.node_min_size
    max_size     = var.node_max_size
  }

  update_config {
    max_unavailable = 1
  }

  labels = merge(
    var.node_labels,
    {
      nodegroup = var.node_group_name
      workload  = "general"
    }
  )

  tags = merge(var.tags, {
    Name        = "${var.cluster_name}-${var.node_group_name}"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  })

 depends_on = [
  aws_eks_cluster.this,
  aws_eks_addon.vpc_cni
]

  lifecycle {
    prevent_destroy = false

    precondition {
      condition = (
        var.node_min_size <= var.node_desired_size &&
        var.node_desired_size <= var.node_max_size
      )
      error_message = "Node scaling must satisfy min_size <= desired_size <= max_size."
    }
  }
}