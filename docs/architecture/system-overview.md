# GitOps EKS Platform – System Overview

## Purpose
A modular AWS and Kubernetes platform demonstrating Infrastructure as Code,
CI/CD, GitOps, progressive delivery, observability, autoscaling and recovery.

## Configuration
- AWS region: `ap-south-1`
- Environment currently configured: `dev`
- Container registry: Amazon ECR
- Kubernetes: Amazon EKS
- Infrastructure: Terraform
- CI: GitLab CI
- GitOps: ArgoCD
- Progressive delivery: Argo Rollouts
- Metrics and dashboards: Prometheus and Grafana
- Node provisioning: Karpenter, subject to completion of IAM prerequisites

## Repository responsibilities
- `terraform/`: AWS infrastructure, reusable modules and environment configuration.
- `kubernetes/`: workload and cluster-level Kubernetes manifests.
- `argocd/`: ArgoCD installation, projects, RBAC and root application.
- `gitops/`: environment-specific desired state and platform applications.
- `monitoring/`: Prometheus, Grafana, alerts and logging configuration.
- `argo-rollouts/`: progressive delivery examples and analysis templates.
- `.gitlab/` and `gitlab/`: application and infrastructure CI templates.
- `docs/`: architecture, operations, reliability, security and cost guidance.

## Delivery model
GitLab CI validates and builds application artifacts, publishes images to ECR,
and updates the GitOps repository. ArgoCD reconciles the Git state. Argo Rollouts
performs configured progressive delivery and metric analysis.

## Status semantics
Source code in this repository is not proof of successful validation or deployment.
A feature is implemented only after its prerequisites and configuration are complete.
A feature is deployed only after explicit authorization and verified execution.
