
variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID."
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID for the EC2 instance."
  type        = string
}

variable "enable_ec2" {
  description = "Enable the management EC2 instance."
  type        = bool
  default     = false
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "m7i-flex.large"
}

variable "key_name" {
  description = "EC2 SSH key pair name."
  type        = string
  default     = "gitops-eks-dev-key"
}

variable "admin_cidr" {
  description = "Authorized IPv4 CIDR allowed to SSH."
  type        = string
  default     = "127.0.0.1/32"

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "admin_cidr must be a valid IPv4 CIDR."
  }
}

variable "root_volume_size" {
  description = "EC2 root volume size in GB."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 100
    error_message = "Root volume size must be between 8 and 100 GB."
  }
}

variable "pem_file_name" {
  description = "Generated private key filename."
  type        = string
  default     = "gitops-eks-dev.pem"
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
  default     = {}
}

variable "public_key_path" {
  description = "Path to the OpenSSH public key corresponding to the separately generated PEM private key."
  type        = string
}

variable "pem_file_path" {
  description = "Path to the separately generated PEM private key."
  type        = string
}
