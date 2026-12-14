# AWS Architecture

## Region and network
The project targets `ap-south-1`. The networking module provisions a VPC,
public and private subnets across configured Availability Zones, an Internet
Gateway, route tables, optional NAT Gateway resources and an S3 Gateway endpoint.

Private subnet tags support internal load balancers and Karpenter discovery.
Public subnet tags support internet-facing load balancers.

## EKS
The EKS module provisions the control plane, managed node group, OIDC provider,
and VPC CNI, CoreDNS and kube-proxy add-ons. Cluster API public access is enabled
in the current development configuration and must be restricted to trusted CIDRs.

## Supporting services
- ECR repositories for frontend, backend and worker images.
- IAM roles for EKS, GitLab federation and workload identities.
- KMS key and CloudTrail audit resources.
- CloudWatch log group and Fluent Bit role.
- AWS Backup plan and selection for the EKS cluster.
- Optional management EC2 instance.

## Production considerations
Use ACM-backed HTTPS, reviewed DNS records, restricted network access,
production-grade multi-AZ capacity, tested backup restoration and explicit
cost estimates before production use.
