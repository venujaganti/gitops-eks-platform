# ADR-003: ArgoCD GitOps

Status: Accepted

## Context
Cluster desired state needs auditable, declarative delivery.

## Decision
Use ArgoCD to reconcile Kubernetes manifests from a protected Git repository.

## Consequences
CI publishes artifacts and updates Git; ArgoCD performs reconciliation.
Repository credentials, AppProjects and branch promotion must be secured.
