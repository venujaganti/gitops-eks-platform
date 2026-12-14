# Security Architecture

- GitLab-to-AWS federation uses OIDC; avoid long-lived AWS access keys.
- IAM roles and policies must be least privilege.
- Restrict EKS public API CIDRs.
- Prefer SSM Session Manager over public SSH.
- Encrypt supported storage and protect Terraform state.
- Enable CloudTrail management-event auditing.
- Do not commit secrets, populated Secret manifests or PEM private keys.
- Run workloads as non-root with restricted capabilities and resource limits.
- Scan images and dependencies; consider SBOM generation and image signing.
- Restrict ArgoCD AppProjects, repository credentials and GitLab branches.

Review actual IAM policies and network rules before deployment; example configuration
and placeholder values are not a completed security assessment.
