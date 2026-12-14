# Kubernetes Network Security

- Apply default-deny policies in application namespaces.
- Allow only required application communication.
- Explicitly permit DNS, database and external dependencies.
- Validate policy enforcement on the EKS CNI.
- Do not rely on NetworkPolicy unless the installed CNI
  implementation supports and enforces it.
- Restrict internet-facing ingress through approved ALB rules.