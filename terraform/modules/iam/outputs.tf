
output "eks_cluster_role_arn" {
  description = "EKS control plane IAM role ARN."
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_node_role_arn" {
  description = "EKS worker node IAM role ARN."
  value       = aws_iam_role.eks_nodes.arn
}

output "gitlab_plan_role_arn" {
  description = "GitLab Terraform plan role ARN."
  value       = try(aws_iam_role.gitlab_plan[0].arn, null)
}

output "gitlab_deploy_role_arn" {
  description = "GitLab Terraform deployment role ARN."
  value       = try(aws_iam_role.gitlab_deploy[0].arn, null)
}

output "eks_admin_role_arn" {
  description = "EKS administrator IAM role ARN."
  value       = aws_iam_role.eks_admin.arn
}