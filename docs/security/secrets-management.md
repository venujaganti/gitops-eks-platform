# Secrets Management

Never commit AWS credentials, GitLab tokens, populated Kubernetes Secret YAML,
PEM private keys or database passwords.

Use AWS Secrets Manager or another approved secret manager and workload identity.
Restrict access by application and environment. Rotate credentials and document
emergency revocation.

Terraform-generated private keys can be stored in Terraform state. Protect state
with encryption, strict IAM, versioning and secure local handling. Prefer SSM
Session Manager or externally managed SSH keys where practical.
