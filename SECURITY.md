# Security Policy

Do not report vulnerabilities through public issues with sensitive details.
Use the repository owner's private security reporting channel.

Never commit AWS credentials, GitLab tokens, PEM private keys, Terraform state,
database passwords or populated Kubernetes Secret manifests.

Security reviews should cover IAM trust and permissions, GitLab OIDC conditions,
EKS endpoint exposure, network controls, image supply chain, ArgoCD AppProjects,
Terraform state protection, CloudTrail and backup access.

This repository contains examples and placeholders. Their presence does not
constitute a completed security audit or production security certification.
