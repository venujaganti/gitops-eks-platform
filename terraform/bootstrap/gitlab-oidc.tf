data "tls_certificate" "gitlab" {
  url = var.gitlab_oidc_url
}


resource "aws_iam_openid_connect_provider" "gitlab" {
  url = var.gitlab_oidc_url

  client_id_list = [
    var.gitlab_oidc_audience
  ]

  thumbprint_list = [
    data.tls_certificate.gitlab.certificates[
      length(data.tls_certificate.gitlab.certificates) - 1
    ].sha1_fingerprint
  ]

  tags = {
    Name      = "gitlab-oidc-provider"
    Project   = "gitops-eks-platform"
    ManagedBy = "Terraform"
  }
}
