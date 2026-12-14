output "repository_urls" {
  description = "ECR repository URLs."

  value = {
    for name, repository in aws_ecr_repository.this :
    name => repository.repository_url
  }
}

output "repository_arns" {
  description = "ECR repository ARNs."

  value = {
    for name, repository in aws_ecr_repository.this :
    name => repository.arn
  }
}

output "repository_names" {
  description = "ECR repository names."

  value = {
    for name, repository in aws_ecr_repository.this :
    name => repository.name
  }
}

output "registry_id" {
  description = "AWS account registry ID."

  value = data.aws_caller_identity.current.account_id
}

output "registry_url" {
  description = "ECR registry URL."

  value = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${data.aws_region.current.region}.amazonaws.com"
}