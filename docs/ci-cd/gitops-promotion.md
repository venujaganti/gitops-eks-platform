# GitOps Promotion

## Development
CI updates the `dev` GitOps branch after successful checks. ArgoCD watches the
configured branch and reconciles the dev overlay.

## Staging and production
Promote the same immutable image digest that passed development. Require protected
branches, approvals, release notes, health validation and a rollback plan.

## Separation of duties
GitLab CI builds and publishes images. ArgoCD reconciles desired state.
Argo Rollouts manages progressive delivery. Do not bypass GitOps with direct
production `kubectl apply` from CI.
