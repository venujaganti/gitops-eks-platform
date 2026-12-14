# Production Readiness Checklist

## AWS
- [ ] Multi-AZ network and route design reviewed.
- [ ] NAT and endpoint costs reviewed.
- [ ] IAM and security groups reviewed.
- [ ] Terraform state protected.
- [ ] CloudTrail and encryption configured.

## EKS
- [ ] Kubernetes version and add-on compatibility verified.
- [ ] Cluster access and node roles reviewed.
- [ ] Metrics Server and EBS CSI prerequisites completed.
- [ ] NetworkPolicy enforcement verified.
- [ ] Karpenter controller and node IAM completed.

## Delivery
- [ ] GitLab OIDC trust and permissions verified.
- [ ] Application Dockerfiles and source present.
- [ ] ECR scan and immutable digest workflow tested.
- [ ] GitOps branch protection and approvals configured.
- [ ] ArgoCD AppProjects restrict resources and destinations.
- [ ] Argo Rollouts analysis and rollback tested.

## Operations
- [ ] Prometheus and Grafana validated.
- [ ] Alert notifications tested.
- [ ] Backup restore tested.
- [ ] RTO/RPO agreed.
- [ ] Cost budget and alerts configured.
- [ ] Incident and rollback runbooks rehearsed.
