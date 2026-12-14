
output "instance_id" {
  description = "Management EC2 instance ID."

  value = try(aws_instance.management[0].id, null)
}

output "public_ip" {
  description = "Management EC2 public IP."

  value = try(aws_instance.management[0].public_ip, null)
}

output "private_ip" {
  description = "Management EC2 private IP."

  value = try(aws_instance.management[0].private_ip, null)
}

output "key_pair_name" {
  description = "AWS SSH key pair name."

  value = try(aws_key_pair.ec2[0].key_name, null)
}

output "pem_file_path" {
  description = "Local generated PEM file path."

  value = try(local_sensitive_file.pem[0].filename, null)
}

output "security_group_id" {
  description = "Management EC2 security group ID."

  value = try(aws_security_group.ec2[0].id, null)
}

output "iam_role_arn" {
  description = "EC2 IAM role ARN."

  value = try(aws_iam_role.ec2[0].arn, null)
}
