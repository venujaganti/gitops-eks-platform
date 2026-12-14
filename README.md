# GitOps EKS Platform

An AWS-based Kubernetes platform demonstrating Infrastructure as Code,
GitLab CI/CD, GitOps, progressive delivery, observability, autoscaling and recovery.

## Configuration
- AWS region: `ap-south-1`
- Current Terraform environment: `dev`
- Platform: Amazon EKS
- Infrastructure: Terraform
- CI/CD: GitLab CI
- Registry: Amazon ECR
- GitOps: ArgoCD
- Progressive delivery: Argo Rollouts
- Autoscaling: Kubernetes HPA and Karpenter
- Observability: Prometheus, Grafana and CloudWatch integration
- Backup: AWS Backup plus application/database-specific recovery

## Repository layout
- `terraform/` – bootstrap, reusable AWS modules and environment configuration
- `kubernetes/` – workloads, namespaces, RBAC, policies and autoscaling
- `argocd/` – ArgoCD installation, AppProjects, RBAC and root applications
- `gitops/` – environment-specific desired state and platform Applications
- `argo-rollouts/` – canary/blue-green examples and metric analysis
- `monitoring/` – Prometheus, Grafana, alerts and Fluent Bit
- `.gitlab/` and `gitlab/` – CI pipeline fragments and Terraform templates
- `docs/` – architecture, operations, security, reliability and cost documentation
- `diagrams/` – Mermaid architecture and workflow diagrams

## Delivery workflow
1. GitLab CI validates and tests application changes.
2. CI builds and scans frontend, backend and worker images.
3. Approved images are published to ECR with immutable release references.
4. CI updates the GitOps repository.
5. ArgoCD reconciles the desired Kubernetes state.
6. Argo Rollouts performs the selected blue-green or canary strategy.
7. Prometheus evaluates configured release health metrics.
8. Failed releases are aborted or rolled back according to configuration.

## Important prerequisites
The uploaded archive is a platform repository and does not include application
source or `docker/{frontend,backend,worker}/Dockerfile` build contexts.
Add those before enabling application image builds.

Replace all `YOUR_NAMESPACE`, `ACCOUNT_ID`, `REPLACE_WITH_*` and example values.
Complete Karpenter controller/node IAM, backup restore permissions, monitoring
service discovery, certificates/DNS and GitLab protected variables before use.

## Safety
No infrastructure deployment is performed by this repository documentation.
Review plans and obtain explicit authorization before creating or changing AWS
resources. Do not run `terraform apply`, `kubectl apply`, Helm installation or
ArgoCD sync during code-generation and review work.
