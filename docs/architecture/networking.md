# Networking Design

- VPC CIDR: configured through `vpc_cidr`.
- Public and private subnet CIDRs: configured per Availability Zone.
- Internet Gateway: public subnet default route.
- NAT Gateway: optional; one shared NAT is the development cost-saving default.
- S3 Gateway endpoint: associated with private route tables.
- Public subnet tag: `kubernetes.io/role/elb=1`.
- Private subnet tag: `kubernetes.io/role/internal-elb=1`.
- Karpenter discovery tag: `karpenter.sh/discovery=<EKS cluster name>`.

A single NAT Gateway is a cost optimization, not a highly available egress design.
Review subnet capacity, route tables, security groups, VPC endpoints and AZ placement
before deployment.
