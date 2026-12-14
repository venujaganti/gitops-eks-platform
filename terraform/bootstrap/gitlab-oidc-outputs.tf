
output "gitlab_oidc_provider_arn" {
  description = "GitLab OIDC provider ARN."
  value       = aws_iam_openid_connect_provider.gitlab.arn
}

output "gitlab_oidc_issuer" {
  description = "GitLab OIDC issuer URL."
  value       = aws_iam_openid_connect_provider.gitlab.url
}

output "gitlab_oidc_audience" {
  description = "GitLab OIDC audience."
  value       = var.gitlab_oidc_audience
}
