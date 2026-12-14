# Kubernetes RBAC Guidelines

- Prefer namespace-scoped Roles and RoleBindings.
- Avoid wildcard permissions.
- Avoid granting cluster-admin to application service accounts.
- Use EKS access entries for IAM identity integration.
- Separate read-only and operational permissions.
- Audit changes to privileged role bindings.