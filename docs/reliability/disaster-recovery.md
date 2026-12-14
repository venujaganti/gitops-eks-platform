# Disaster Recovery

## Recovery sequence
1. Recover AWS account access and required IAM roles.
2. Recover networking and Terraform prerequisites.
3. Recreate or restore EKS and required add-ons.
4. Restore ArgoCD and GitOps reconciliation.
5. Restore application workloads and configuration.
6. Restore databases and persistent data.
7. Restore DNS, ingress and TLS.
8. Run acceptance and data-consistency tests.

Define RTO/RPO with application owners. Test restores periodically and record
actual recovery time, data loss and manual dependencies.
