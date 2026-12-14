
module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  environment  = var.environment
  cluster_name = var.eks_cluster_name

  vpc_id = module.networking.vpc_id

  tags = local.common_tags
}
