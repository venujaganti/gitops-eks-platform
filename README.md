# GitOps EKS Platform

An AWS platform provisioned with Terraform and deployed to Amazon EKS. GitLab CI
builds and publishes immutable container images to Amazon ECR; GitOps promotion
updates the GitHub repository tracked by Argo CD.

## Architecture and ownership

- **Terraform** provisions the VPC, subnets, NAT, EKS cluster and managed node
  group, IAM roles and policies, ECR repositories, KMS, CloudTrail, AWS Backup,
  CloudWatch log group, EBS CSI add-on, and optional management EC2.
- **Amazon ECR** stores frontend, backend and worker images. EKS worker nodes
  receive ECR pull permissions through their Terraform-managed IAM role.
  Management EC2 and GitLab deployment roles receive scoped push permissions.
- **Amazon EKS** runs application pods. The EC2 management role is registered
  as an EKS access entry when EC2 is enabled (enabled by default in dev).
- **Argo CD** deploys the application overlay, Prometheus/Grafana, Fluent Bit
  and metrics-server from GitOps manifests. Karpenter and Argo Rollouts examples
  remain optional and are not part of the default dev sync.
- **Prometheus and Grafana** are installed by the kube-prometheus-stack Helm
  chart through Argo CD, not directly by Terraform. Terraform supplies the EKS
  infrastructure and Fluent Bit's CloudWatch IAM/log-group integration.
- **Prometheus** scrapes the backend `/metrics` endpoint using a ServiceMonitor.
  Grafana loads dashboard JSON files through its dashboard sidecar.
- **Management EC2** is a deployment/administration host, not the application
  runtime. Terraform outputs its instance ID and public/private IP addresses.
  Terraform generates the PEM private key locally. The TLS private-key resource
  also stores sensitive key material in Terraform state, so protect the remote
  state backend and never commit the PEM.

## Repository layout

- `terraform/bootstrap/` – S3 state bucket and GitLab OIDC bootstrap.
- `terraform/environments/dev/` – development environment root module.
- `terraform/modules/` – reusable AWS infrastructure modules.
- `docker/` – frontend, backend and worker Docker build contexts.
- `kubernetes/` – namespaces, workloads, services, policies and overlays.
- `argocd/` and `gitops/` – Argo CD projects, root app and child Applications.
- `monitoring/` – Prometheus rules, ServiceMonitor, Grafana dashboards and
  Fluent Bit/Prometheus Helm values.
- `.gitlab/` and `gitlab/` – GitLab CI jobs and Terraform templates.
- `docs/` and `scripts/` – runbooks, validation and helper scripts.

## Required configuration

1. Copy `terraform/environments/dev/terraform.tfvars.example` to
   `terraform/environments/dev/terraform.tfvars`.
2. Confirm the AWS account-specific GitLab OIDC provider ARN and GitLab
   project path. The EKS administrator principal defaults to the current
   account root; optionally set `eks_admin_user_arn` to a trusted IAM user or
   role ARN. OIDC thumbprints are derived from the TLS certificate chain.
3. Replace `YOUR_PUBLIC_IP/32` in both `admin_cidr` and
   `eks_public_access_cidrs` with the administrator's current public IPv4 CIDR.
   Do not use `0.0.0.0/0`.
4. Confirm the S3 state bucket in `terraform/environments/dev/backend.tf`
   already exists and the operator has backend access. The dev state key is
   isolated from bootstrap state. If the bucket does not exist, bootstrap it
   first using `terraform/bootstrap/terraform.tfvars.example`; if it already
   exists but has no Terraform state, import it rather than attempting to
   recreate it.
5. Configure GitLab CI/CD variables:
   - `AWS_ACCOUNT_ID`
   - `AWS_ECR_PUSH_ROLE_ARN` (Terraform output `gitlab_ecr_push_role_arn`)
   - `AWS_TERRAFORM_PLAN_ROLE_ARN` (Terraform output
     `gitlab_terraform_plan_role_arn`)
   - `GITHUB_USERNAME`, `GITHUB_TOKEN`, `GITHUB_REPOSITORY`

   `GITHUB_TOKEN` must be a masked/protected token with repository contents
   write permission. `GITHUB_REPOSITORY` is `venujaganti/gitops-eks-platform`.
   The GitLab OIDC roles trust the exact project path and `master` branch.
6. Create the Kubernetes Secret `grafana-admin` in namespace `monitoring`
   containing keys `admin-user` and `admin-password` before syncing the
   monitoring chart. Do not commit its values.
7. Ensure the Fluent Bit service-account role annotation in
   `monitoring/fluent-bit/values.yaml` matches Terraform output
   `fluent_bit_role_arn` if the AWS account or naming changes.

## EC2 key and deployment workflow

The dev environment enables the management EC2 instance by default and uses
`t3.small` as the initial EC2 and EKS node type. This is not a guarantee of
Free Tier eligibility or zero cost. Review AWS pricing and your available
credits before applying.

On Windows PowerShell, from the repository root:

```powershell
Copy-Item .\terraform\environments\dev\terraform.tfvars.example `
  .\terraform\environments\dev\terraform.tfvars

# Edit terraform.tfvars first; set real administrator CIDRs and account values.
.\scripts\generate-ssh-key.ps1

terraform -chdir=terraform fmt -check -recursive
terraform -chdir=terraform/environments/dev init
terraform -chdir=terraform/environments/dev validate
terraform -chdir=terraform/environments/dev plan
```

Review the plan carefully before applying. Replacing an existing key pair may
also replace the management EC2 so the new key is usable; review the downtime
and IP change in the plan. After explicit approval:

```powershell
terraform -chdir=terraform/environments/dev apply
terraform -chdir=terraform/environments/dev output ec2_instance_id
terraform -chdir=terraform/environments/dev output ec2_public_ip
terraform -chdir=terraform/environments/dev output ec2_private_ip
terraform -chdir=terraform/environments/dev output -raw ec2_pem_file_path
```

Use the PEM key to connect to the management host:

```powershell
ssh -i .\terraform\environments\dev\keys\gitops-eks-dev.pem ec2-user@<EC2_PUBLIC_IP>
```

The management EC2 is not automatically a self-hosted GitLab runner. GitLab CI
builds images unless a restricted self-hosted runner is separately installed
and registered on EC2. On the management host, use its instance profile (no
static AWS keys), install AWS CLI, kubectl, Helm and Git, then configure access:

```bash
aws eks update-kubeconfig --region ap-south-1 --name gitops-eks-dev
kubectl get nodes
```

Argo CD should reconcile the child Applications from `gitops/apps/dev`.
Verify pods, services, PVCs, Prometheus targets and Grafana dashboards after
syncing. Prometheus/Grafana, Fluent Bit and metrics-server are delivered
through Argo CD; they are not installed by `terraform apply`.

## Validation and safety

- Validate YAML/JSON and Kustomize resources before pushing.
- Run `terraform fmt -check -recursive`, `terraform init -backend=false` and
  `terraform validate` in a disposable validation workspace when provider
  access is available.
- Run a fresh Terraform plan against the intended AWS account before applying.
- Do not commit `.tfstate`, plan files, `.terraform/`, local `.tfvars`, PEM files
  or credentials.
- No AWS infrastructure is created by the archive review itself.

## Optional components not enabled in the default dev sync

- The AWS Load Balancer Controller values still contain VPC/role placeholders.
  Its Terraform IAM policy and Argo CD chart Application must be added before
  expecting an ALB address for the existing Ingress.
- Karpenter manifests still contain controller/node IAM and cluster-specific
  placeholders. Do not sync them until those Terraform IAM roles, controller
  chart settings, node role and discovery settings have been completed.
- Argo Rollouts examples are separate from the Deployment-based dev overlay.
  Do not sync them alongside the current Deployments without migrating the
  workloads and Services to Rollout resources.
- Staging and production Application manifests are templates; matching
  Kubernetes overlays and Terraform environment roots must be created first.
