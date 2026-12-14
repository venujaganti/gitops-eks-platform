
module "audit" {
  source = "../../modules/audit"

  project_name = var.project_name
  environment  = var.environment

  log_retention_days = 365

  tags = local.common_tags
}
