
output "project_name" {
  description = "Project identifier."
  value       = var.project_name
}

output "environment" {
  description = "Environment name."
  value       = var.environment
}

output "aws_region" {
  description = "Configured AWS region."
  value       = var.aws_region
}

output "name_prefix" {
  description = "Common resource naming prefix."
  value       = local.name_prefix
}

output "availability_zones" {
  description = "Selected Availability Zones."
  value       = var.availability_zones
}

output "common_tags" {
  description = "Common resource tags."
  value       = local.common_tags
}


# Networking outputs

output "vpc_id" {
  description = "GitOps platform VPC ID."
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = module.networking.private_subnet_ids
}

output "nat_gateway_ids" {
  description = "NAT Gateway IDs."
  value       = module.networking.nat_gateway_ids
}

# EC2 outputs

output "ec2_instance_id" {
  description = "Management EC2 instance ID."
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "Management EC2 public IP."
  value       = module.ec2.public_ip
}

output "ec2_private_ip" {
  description = "Management EC2 private IP."
  value       = module.ec2.private_ip
}

output "ec2_key_pair_name" {
  description = "AWS EC2 key pair name."
  value       = module.ec2.key_pair_name
}

output "ec2_pem_file_path" {
  description = "Local PEM file path."
  value       = module.ec2.pem_file_path
}

output "ec2_security_group_id" {
  description = "EC2 security group ID."
  value       = module.ec2.security_group_id
}


# IAM outputs

output "eks_cluster_role_arn" {
  value = module.iam.eks_cluster_role_arn
}

output "eks_node_role_arn" {
  value = module.iam.eks_node_role_arn
}

output "gitlab_plan_role_arn" {
  value = module.iam.gitlab_plan_role_arn
}

output "gitlab_deploy_role_arn" {
  value = module.iam.gitlab_deploy_role_arn
}

# Security outputs

output "eks_cluster_security_group_id" {
  value = module.security.eks_cluster_security_group_id
}

output "eks_node_security_group_id" {
  value = module.security.eks_node_security_group_id
}

# KMS outputs

output "kms_key_arn" {
  value = module.kms.kms_key_arn
}

output "kms_key_id" {
  value = module.kms.kms_key_id
}

# CloudTrail outputs

output "cloudtrail_arn" {
  value = module.audit.cloudtrail_arn
}

output "cloudtrail_bucket_name" {
  value = module.audit.cloudtrail_bucket_name
}

# Observability outputs

output "cloudwatch_log_group_name" {
  description = "Container log group name."
  value       = module.observability.cloudwatch_log_group_name
}

output "cloudwatch_log_group_arn" {
  description = "Container log group ARN."
  value       = module.observability.cloudwatch_log_group_arn
}

output "fluent_bit_role_arn" {
  description = "Fluent Bit IRSA role ARN."
  value       = module.observability.fluent_bit_role_arn
}

output "fluent_bit_policy_arn" {
  description = "Fluent Bit CloudWatch policy ARN."
  value       = module.observability.fluent_bit_policy_arn
}
output "eks_admin_role_arn" {
  description = "IAM role assumed by the administrator IAM user."
  value       = module.iam.eks_admin_role_arn
}

output "management_ec2_role_arn" {
  description = "IAM instance profile role used by management EC2."
  value       = module.ec2.iam_role_arn
}

output "gitlab_terraform_plan_role_arn" {
  description = "GitLab OIDC role for Terraform plan."
  value       = module.iam.gitlab_plan_role_arn
}

output "gitlab_ecr_push_role_arn" {
  description = "GitLab OIDC role for ECR image publishing."
  value       = module.iam.gitlab_deploy_role_arn
}
