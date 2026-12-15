# The private key is generated locally before Terraform is applied.
# Terraform imports only the public key, so private key material is not stored in state.
resource "aws_key_pair" "ec2" {
  count = var.enable_ec2 ? 1 : 0

  key_name   = var.key_name
  public_key = file(var.public_key_path)

  tags = merge(var.tags, {
    Name        = var.key_name
    Project     = var.project_name
    Environment = var.environment
  })
}
