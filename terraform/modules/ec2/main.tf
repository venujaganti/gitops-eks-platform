
data "aws_region" "current" {}

data "aws_ssm_parameter" "amazon_linux_2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "management" {
  count = var.enable_ec2 ? 1 : 0

  ami           = data.aws_ssm_parameter.amazon_linux_2023.value
  instance_type = var.instance_type

  subnet_id = var.public_subnet_id

  vpc_security_group_ids = [
    aws_security_group.ec2[0].id
  ]

  key_name = aws_key_pair.ec2[0].key_name

  iam_instance_profile = aws_iam_instance_profile.ec2[0].name

  associate_public_ip_address = true

  monitoring = true

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"
  }

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true

    tags = merge(var.tags, {
      Name = "${var.project_name}-${var.environment}-ec2-root"
    })
  }

  tags = merge(var.tags, {
    Name        = "${var.project_name}-${var.environment}-management"
    Project     = var.project_name
    Environment = var.environment
    Role        = "Management"
  })

  depends_on = [
    aws_iam_role_policy_attachment.ssm,
    local_sensitive_file.ec2_pem
  ]

  # If a newly generated public key replaces the imported key pair, replace
  # the instance too so the new PEM is actually installed for SSH access.
  lifecycle {
    replace_triggered_by = [
      aws_key_pair.ec2
    ]
  }
}
