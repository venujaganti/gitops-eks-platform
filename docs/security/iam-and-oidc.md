# IAM and OIDC

Use GitLab OIDC federation for CI-to-AWS access. Restrict trust policies to the
exact GitLab project path, branch or protected environment and token audience.
Separate plan, image-push and deployment permissions. Avoid AdministratorAccess.
Use workload identity for Kubernetes workloads and rotate/review credentials.
