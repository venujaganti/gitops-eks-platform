# Terraform review and SSH key setup

## Changes made in this review

- EKS administrator access now uses `var.cluster_admin_role_arn`; the previous hard-coded IAM role ARN was ignored even though the environment already passed an admin role variable.
- EC2 key-pair creation now imports the public key from `terraform/environments/dev/keys/gitops-eks-dev.pub`.
- The private PEM is generated locally and is not stored in Terraform state. This avoids the `tls_private_key` state exposure in the previous implementation.
- The EC2 module output reports the expected local PEM path.

## Use the generated key

The review package includes the matching `terraform/environments/dev/keys/gitops-eks-dev.pub`.
The private key is delivered separately as `gitops-eks-dev.pem`. Keep it outside Git and do not email or commit it.

To create a replacement key pair, run `scripts/generate-ssh-key.sh` from a Bash environment with OpenSSL and OpenSSH installed. The script refuses to overwrite existing keys.

The EC2 management instance and AWS key pair are disabled by default. To create them, set the following in your local `terraform.tfvars`:

```hcl
enable_ec2 = true
```

Then run Terraform from `terraform/environments/dev`. The key pair is imported from the public key file; the private key remains local.

## Validation performed

- Parsed all 96 YAML/YML files: no syntax errors.
- Parsed all 3 JSON files: no syntax errors.
- Ran `bash -n` against all 8 shell scripts: no syntax errors.
- Inspected Terraform EKS, managed node group, IAM, networking, EC2 key-pair and environment wiring.
- Terraform CLI, OpenTofu, kubectl, Helm and Kustomize were not available in the review environment. Therefore `terraform fmt`, `terraform init`, `terraform validate`, `terraform plan`, Kubernetes schema validation and a live AWS deployment were not run.

## Important before applying

- The actual `terraform.tfvars` and Terraform state files were excluded from the cleaned package. Copy `terraform.tfvars.example` to `terraform.tfvars` and supply your own values.
- Configure a remote encrypted Terraform backend with locking before using this for shared or production infrastructure.
- Never upload `.terraform/`, `*.tfstate*`, real `*.tfvars`, `*.pem` or credentials to source control.
- Review the EKS OIDC thumbprint and public API CIDRs for your AWS account before applying.
