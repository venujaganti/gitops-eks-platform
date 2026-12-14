# ArgoCD Troubleshooting

## OutOfSync
Check repository URL, branch, path, credentials, Kustomize build output and
differences between desired and live state.

## Degraded
Inspect Kubernetes events, pod readiness, image pull errors, missing secrets,
service selectors, endpoints, ingress and controller logs.

## Repository errors
Verify deploy-token scope, expiration, repository URL and network connectivity.

Fix the Git source of truth rather than repeatedly editing live resources.
