# Terraform dev review and SSH key setup

## Dev environment corrections

- Set the EKS Kubernetes version default to `1.34`.
- Use `t3.small` as the initial managed-node and management-instance type instead of the previous `m7i-flex.large` default, which caused instance eligibility/capacity issues in the user's account. Confirm regional availability and account pricing before deployment.
- Make the GitLab OIDC provider ARN and project path defaults match the configured GitLab project.
- Make the EKS administrator principal optional. If omitted, Terraform trusts the current AWS account root; an IAM user or role ARN can be supplied instead.
- Only create the EC2 management-role access entry when management EC2 is enabled.
- Generate an RSA SSH key with the Terraform TLS provider, register its public key in EC2, and write the private key locally with file permission `0600`.
- Enable the management EC2 instance by default so the EC2 ID, public/private IP, key-pair name, and PEM path outputs are populated after a successful apply.

## PEM key security

The PEM is written to `terraform/environments/dev/keys/gitops-eks-dev.pem`. The `keys` directory is included in the project and the `.gitignore` excludes private keys.

**Important:** `tls_private_key` stores private key material in Terraform state even though the output and local file are sensitive. Keep the S3 state bucket encrypted, access-restricted, and versioned. Never commit the PEM or state file. If you require a design where private key material never enters Terraform state, generate the key outside Terraform and pass only its public key to Terraform.

## Before running Terraform

1. Copy `terraform.tfvars.example` to `terraform.tfvars`.
2. Replace `YOUR_PUBLIC_IP/32` in both `admin_cidr` and `eks_public_access_cidrs` with your current public IPv4 CIDR. Do not use `0.0.0.0/0`.
3. Confirm `gitlab_oidc_provider_arn` and `gitlab_project_path` match your AWS account and GitLab project.
4. Confirm the S3 backend bucket exists and the state key is the one already used by this environment.
5. From `terraform/environments/dev`, run `terraform fmt -recursive`, `terraform init`, `terraform validate`, and `terraform plan`.
6. Review the plan carefully before deciding whether to apply. This package has not been applied to AWS.

The default SSH CIDR is intentionally loopback-only. If you do not update `admin_cidr`, direct SSH from your workstation will be blocked; use the EC2 Systems Manager session capability instead. The EC2 instance role includes `AmazonSSMManagedInstanceCore`.

## Cost and availability

EKS control planes, NAT Gateways, EC2 instances, EBS volumes, CloudWatch, backups, and data transfer can incur charges. `t3.small` is a smaller starting size, not a guarantee of Free Tier eligibility or zero cost. Check current pricing and instance availability in `ap-south-1` before applying.

## Validation status

The source files were statically reviewed and corrected. Terraform CLI validation and a live AWS plan/apply have not been run in this environment. No AWS resources were created or modified by this review.
