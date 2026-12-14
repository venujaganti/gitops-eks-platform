
module "kms" {
  source = "../../modules/kms"

  project_name = var.project_name
  environment  = var.environment

  deletion_window_days = 30

  tags = local.common_tags
}
