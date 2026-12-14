# Karpenter installation

Install Karpenter using its official Helm chart through ArgoCD.

Required prerequisites:

1. EKS cluster and OIDC provider.
2. Karpenter controller IAM role.
3. Karpenter node IAM role.
4. EC2 instance profile / node identity configuration.
5. SQS interruption queue and EventBridge rules if interruption handling is enabled.
6. Private subnet discovery tags.
7. Security group discovery tags.
8. EKS access configuration for Karpenter-managed nodes.

Pin the Karpenter chart and controller version.
Use a matching AWS provider version and CRDs.

The controller role and node role are different identities:
- Controller role provisions EC2 resources.
- Node role is assumed by the EC2 worker nodes.

Do not grant the controller role broad AdministratorAccess.

Official documentation:
https://karpenter.sh/docs/