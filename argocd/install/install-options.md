# ArgoCD Installation

## Installation approach

Install ArgoCD in the argocd namespace using a pinned,
official ArgoCD release manifest or a pinned Helm chart.

## Recommended components

- argocd-server
- argocd-repo-server
- argocd-application-controller
- argocd-applicationset-controller
- argocd-dex-server (if required)
- argocd-redis

## Security

- Use TLS for the ArgoCD API.
- Avoid exposing the ArgoCD server publicly without authentication.
- Use private networking or a secured ingress.
- Disable unnecessary admin access.
- Store repository credentials in Kubernetes Secrets
  or a supported external secrets integration.
- Pin the ArgoCD version.
- Review the official release manifests before installation.

## High availability

Start with a single-instance development deployment.
Plan separate resource sizing and HA settings for production.