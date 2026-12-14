
resource "aws_security_group" "ec2" {
  count = var.enable_ec2 ? 1 : 0

  name        = "${var.project_name}-${var.environment}-ec2-sg"
  description = "Restricted SSH access to management EC2."
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from authorized administrator IP only."

    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  egress {
    description = "Outbound IPv4 traffic."

    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-ec2-sg"
  })
}
