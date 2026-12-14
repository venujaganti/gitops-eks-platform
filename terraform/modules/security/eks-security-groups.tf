
resource "aws_security_group" "eks_cluster" {
  name        = "${var.project_name}-${var.environment}-eks-cluster-sg"
  description = "Security group for EKS control plane."
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-cluster-sg"
  })
}

resource "aws_security_group" "eks_nodes" {
  name        = "${var.project_name}-${var.environment}-eks-nodes-sg"
  description = "Security group for EKS worker nodes."
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name                         = "${var.project_name}-${var.environment}-eks-nodes-sg"
    "karpenter.sh/discovery"     = var.cluster_name
  })
}
