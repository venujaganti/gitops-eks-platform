
resource "aws_iam_openid_connect_provider" "gitlab" {
  url = var.gitlab_oidc_url

  client_id_list = [
    var.gitlab_oidc_audience
  ]

  thumbprint_list = var.gitlab_oidc_thumbprints

  tags = {
    Name      = "gitlab-oidc-provider"
    Project   = "gitops-eks-platform"
    ManagedBy = "Terraform"
  }
}
