# Terraform generates an SSH key pair for the optional management EC2 instance.
# The private key is marked sensitive and written locally with owner-only permissions.
# IMPORTANT: tls_private_key material is stored in Terraform state; protect and encrypt
# the state backend and never commit the generated PEM file.
resource "tls_private_key" "ec2" {
  count     = var.enable_ec2 ? 1 : 0
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_sensitive_file" "ec2_pem" {
  count           = var.enable_ec2 ? 1 : 0
  filename        = var.pem_file_path
  content         = tls_private_key.ec2[0].private_key_pem
  file_permission = "0600"
}

resource "aws_key_pair" "ec2" {
  count      = var.enable_ec2 ? 1 : 0
  key_name   = var.key_name
  public_key = tls_private_key.ec2[0].public_key_openssh

  tags = merge(var.tags, {
    Name        = var.key_name
    Project     = var.project_name
    Environment = var.environment
  })
}
