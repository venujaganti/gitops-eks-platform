# Contributing

- Preserve the existing repository structure unless a reviewed change requires it.
- Keep Terraform modules reusable and environment inputs explicit.
- Pin provider, chart and tool versions.
- Run formatting, YAML, Kustomize, Terraform and security validation locally.
- Do not commit credentials, private keys, generated state or populated secrets.
- Make GitOps changes through protected branches and reviewable commits.
- Include rollback and operational implications for workload changes.
- Do not deploy infrastructure or synchronize ArgoCD as part of a code review.
