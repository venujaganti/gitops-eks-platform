# Rollback Runbook

1. Identify the affected service, environment and image digest.
2. Inspect Rollout and AnalysisRun status.
3. Determine whether Argo Rollouts already aborted the release.
4. Identify the last known-good image digest.
5. Revert the GitOps image reference to that digest.
6. Allow ArgoCD to reconcile the desired state.
7. Verify stable pods, ingress, smoke tests and metrics.
8. Record incident timeline and root cause.

Database migrations and persistent data changes require a separate recovery plan.
