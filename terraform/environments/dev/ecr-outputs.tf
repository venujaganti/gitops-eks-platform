output "ecr_registry_url" {
  description = "ECR registry URL."
  value       = module.ecr.registry_url
}

output "ecr_registry_id" {
  description = "AWS account registry ID."
  value       = module.ecr.registry_id
}

output "ecr_repository_urls" {
  description = "Application repository URLs."
  value       = module.ecr.repository_urls
}

output "ecr_repository_arns" {
  description = "Application repository ARNs."
  value       = module.ecr.repository_arns
}