# Architecture Decision Records

## ADR-001: Terraform
Status: Accepted. Use reusable modules and environment-specific configuration
for repeatable, reviewable AWS infrastructure changes.

## ADR-002: Amazon EKS
Status: Accepted. Use managed Kubernetes control plane integrated with AWS services.

## ADR-003: ArgoCD GitOps
Status: Accepted. Git is the desired-state source of truth; CI publishes artifacts
and updates GitOps configuration rather than directly applying production manifests.

## ADR-004: Argo Rollouts
Status: Accepted. Use blue-green and canary strategies with explicit health analysis.
Select one strategy per Rollout object.

## ADR-005: Karpenter
Status: Accepted, implementation prerequisites pending. Use bounded NodePools for
workload-driven capacity and consolidation. Complete controller/node IAM, cluster
discovery, interruption handling (if enabled), and restore/upgrade procedures.
