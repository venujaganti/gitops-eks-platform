
variable "project_name" {
  description = "Project name."
  type        = string
  default     = "gitops-eks-platform"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "Environment must be dev, staging, or production."
  }
}

variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "VPC CIDR range."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "Provide a valid IPv4 CIDR block."
  }
}

variable "availability_zones" {
  description = "Availability zones used by the platform."
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]

  validation {
    condition = (
      length(var.availability_zones) >= 2 &&
      length(distinct(var.availability_zones)) == length(var.availability_zones)
    )
    error_message = "At least two unique Availability Zones are required."
  }
}

variable "common_tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}


variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "enable_nat_gateway" {
  description = "Enable NAT Gateway."
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Use one NAT Gateway for cost savings."
  type        = bool
  default     = true
}

variable "enable_ec2" {
  description = "Enable management EC2 instance."
  type        = bool
  default     = false
}

variable "ec2_instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "m7i-flex.large"
}

variable "ec2_key_name" {
  description = "EC2 key pair name."
  type        = string
  default     = "gitops-eks-dev-key"
}

variable "admin_cidr" {
  description = "Authorized SSH administrator IP CIDR."
  type        = string
  default     = "127.0.0.1/32"

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "Provide a valid IPv4 CIDR."
  }
}

variable "ec2_root_volume_size" {
  description = "EC2 root disk size."
  type        = number
  default     = 20
}

variable "pem_file_name" {
  description = "Generated SSH private key filename."
  type        = string
  default     = "gitops-eks-dev.pem"
}
