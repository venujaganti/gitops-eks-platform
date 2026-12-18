# Uploaded Archive Review – Corrected Revision

## Scope

Reviewed the uploaded `gitops-eks-platform.zip` file inventory and extracted
source tree. Static checks covered Terraform variable references and module
wiring, YAML/JSON parsing, local Kustomize references, CI build/promotion paths,
EKS/ECR/IAM/EC2 integration, monitoring, and repository hygiene.

The original archive contained 547 ZIP entries and approximately 1.7 GB of
uncompressed data. It included Git internals, Terraform provider caches,
Terraform state files, saved plans, and local variable files in addition to
source code. Those generated/local artifacts are excluded from the corrected
source archive.

## Corrections applied

- Corrected the dev Terraform backend key so it no longer points at the
  bootstrap state object.
- Aligned the EC2 example with `m7i-flex.large`, enabled the optional
  management host in the example, added a Windows PowerShell PEM generator,
  and retained Terraform outputs for EC2 public/private IPs and instance ID.
- Connected the EC2 instance profile to EKS access entries and scoped ECR push
  permissions; retained SSM Session Manager permissions.
- Replaced hardcoded EKS admin account/region/cluster policy ARNs with values
  derived from Terraform inputs and the AWS caller identity.
- Added the IAM user's explicit permission to assume the Terraform-created EKS
  administrator role.
- Added a Terraform plan IAM policy and GitLab OIDC-based plan authentication.
- Added the EBS CSI driver IAM role/add-on required by the `gp3` PVCs.
- Matched the Kubernetes `gp3` StorageClass name to Prometheus/Grafana values.
- Fixed Docker build contexts so each Dockerfile sees its own application files.
- Fixed GitOps image promotion to update the existing ECR repository reference
  and immutable commit-SHA tag for all three services.
- Aligned GitLab promotion with the GitHub `master` repository watched by
  Argo CD; documented the required GitHub token and CI variables.
- Added Prometheus instrumentation to the backend, aligned its ServiceMonitor
  with the Service's named port/labels, and corrected dashboard/alert queries.
- Added network-policy rules for Prometheus scraping, frontend-to-backend
  egress, and internal VPC ingress/health checks.
- Added the monitoring Applications and metrics-server (for HPA resource metrics) to the active dev root Kustomization.
  Removed the stale duplicate dev Argo CD Application.
- Kept Karpenter and Argo Rollouts out of the default dev sync because their
  IAM/chart/image or workload-migration prerequisites are not complete.
- Removed UTF-8 BOMs from source/manifests, corrected the README, and tightened
  `.gitignore`.

## Static checks performed

- ZIP CRC integrity: passed.
- YAML/YML parsing: passed for all extracted YAML files.
- JSON parsing: passed for all extracted JSON files.
- Local Kustomize resource/file references: no missing paths found.
- Terraform variable references: no undeclared `var.*` references found in
  the environment and reusable modules.
- Source inventory and generated/local artifact review completed.

## Not verified in this environment

The Terraform, kubectl, Helm, Kustomize and GitLab CLI binaries could not be
executed here. Therefore Terraform formatting/validation/plan, Kustomize build,
Helm template rendering, GitLab CI lint, AWS API checks, live ECR image
availability, Argo CD sync and runtime Prometheus scraping remain unverified.
No AWS resources were created or modified.

## Required before deployment

1. Create `terraform.tfvars` from the example and provide the correct AWS
   account, GitLab OIDC provider/project, IAM admin user ARN, supported EKS
   version, verified OIDC thumbprint, and actual administrator public CIDR.
2. Confirm the existing S3 backend bucket is accessible and that the dev state
   key is correct for this account.
3. Configure GitLab CI variables `AWS_ACCOUNT_ID`, `AWS_ECR_PUSH_ROLE_ARN`,
   `AWS_TERRAFORM_PLAN_ROLE_ARN`, `GITHUB_USERNAME`, `GITHUB_TOKEN`, and
   `GITHUB_REPOSITORY`.
4. Generate the PEM key locally before Terraform apply. Keep the private key
   outside Git and backups.
5. Create the `grafana-admin` Secret in the monitoring namespace before
   syncing the monitoring chart.
6. Confirm the AWS Load Balancer Controller and ingress integration before
   expecting the ALB Ingress resource to receive an address. The current
   controller values file still has placeholders and is not in the active
   dev sync.
7. Karpenter needs Terraform-managed controller/node IAM and finalized chart
   settings before activation. Argo Rollouts needs workload/service migration
   before activation.
8. Run fresh local validation and Terraform plan, review the cost and security
   implications, and only then approve `terraform apply`.

## Status

The corrected archive is a cleaned and statically reviewed source revision.
It is not a claim of successful Terraform validation, AWS deployment, or
production readiness.
