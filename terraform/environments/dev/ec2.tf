module "ec2" {
  source = "../../modules/ec2"

  project_name = var.project_name
  environment  = var.environment

  vpc_id = module.networking.vpc_id

  public_subnet_id = module.networking.public_subnet_ids[0]

  enable_ec2 = var.enable_ec2

  instance_type = var.ec2_instance_type

  key_name = var.ec2_key_name

  admin_cidr = var.admin_cidr

  root_volume_size = var.ec2_root_volume_size

  public_key_path = "${path.module}/keys/gitops-eks-dev.pub"
  pem_file_path   = "${path.module}/keys/${var.pem_file_name}"

  tags = local.common_tags
}
