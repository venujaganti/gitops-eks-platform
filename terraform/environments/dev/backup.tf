module "backup" {
  source = "../../modules/backup"

  project_name = var.project_name
  environment  = var.environment

  eks_cluster_arn = module.eks.cluster_arn

  backup_retention_days = 14
  backup_schedule       = "cron(0 18 * * ? *)"

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}