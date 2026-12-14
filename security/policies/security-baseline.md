
# GitOps EKS Platform Security Baseline

## IAM
- Separate EKS cluster and node roles.
- Use least-privilege policies.
- No hardcoded AWS credentials.
- GitLab OIDC authentication.
- Restrict OIDC trust to exact project and branch.
- Separate plan and deploy roles.

## Network
- EKS nodes use private subnets.
- SSH restricted to authorized CIDR.
- Separate EKS cluster and node security groups.
- Restrict unnecessary inbound traffic.

## Encryption
- Enable KMS automatic rotation.
- Encrypt EBS volumes.
- Protect Terraform state.
- Use AWS Secrets Manager for application secrets.

## Auditing
- Enable multi-region CloudTrail.
- Enable log-file integrity validation.
- Protect CloudTrail S3 logs.
- Retain logs according to compliance requirements.

## Kubernetes
- Use EKS access entries.
- Apply Kubernetes RBAC.
- Avoid cluster-admin permissions for applications.
- Use Pod Identity or IRSA for workload permissions.
