# Cost Optimization

- Keep optional management EC2 disabled unless needed.
- Use bounded node group and Karpenter capacity.
- Use one NAT Gateway only for development where its availability trade-off is accepted.
- Apply ECR lifecycle and log-retention policies.
- Right-size workload requests and limits.
- Remove unused volumes and obsolete resources through approved workflows.
- Review CloudWatch ingestion and Prometheus retention.
- Do not reduce required production security, availability or backup coverage
  solely to lower cost.
