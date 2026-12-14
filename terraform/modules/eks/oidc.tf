data "tls_certificate" "eks_oidc" {
  url = aws_eks_cluster.this.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "eks" {
  url = aws_eks_cluster.this.identity[0].oidc[0].issuer

  client_id_list = [
    "sts.amazonaws.com"
  ]

  # Use the verified thumbprint supplied to the module.
  # Review it against the certificate chain before deployment.
  thumbprint_list = [
    var.eks_oidc_thumbprint
  ]

  tags = merge(var.tags, {
    Name        = "${var.cluster_name}-oidc"
    Project     = var.project_name
    Environment = var.environment
  })
}