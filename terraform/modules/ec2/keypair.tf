
resource "tls_private_key" "ec2" {
  count = var.enable_ec2 ? 1 : 0

  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "ec2" {
  count = var.enable_ec2 ? 1 : 0

  key_name   = var.key_name
  public_key = tls_private_key.ec2[0].public_key_openssh

  tags = merge(var.tags, {
    Name        = var.key_name
    Project     = var.project_name
    Environment = var.environment
  })
}

resource "local_sensitive_file" "pem" {
  count = var.enable_ec2 ? 1 : 0

  content = tls_private_key.ec2[0].private_key_openssh

  filename = "${path.root}/${var.pem_file_name}"

  file_permission = "0400"
}
