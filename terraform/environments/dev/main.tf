# Environment-level validation checks.
check "environment_configuration" {
  assert {
    condition = (
      var.environment != "production" ||
      length(var.availability_zones) >= 2
    )

    error_message = "Production requires at least two Availability Zones."
  }
}

check "region_configuration" {
  assert {
    condition     = var.aws_region == "ap-south-1"
    error_message = "This project is currently configured for ap-south-1."
  }
}

check "subnet_configuration" {
  assert {
    condition = (
      length(var.public_subnet_cidrs) == length(var.availability_zones) &&
      length(var.private_subnet_cidrs) == length(var.availability_zones)
    )
    error_message = "Public/private subnet CIDR counts must match availability_zones."
  }
}

check "restricted_administrator_access" {
  assert {
    condition = (
      var.admin_cidr != "0.0.0.0/0" &&
      alltrue([
        for cidr in var.eks_public_access_cidrs :
        cidr != "0.0.0.0/0" && can(cidrhost(cidr, 0))
      ])
    )
    error_message = "SSH and the public EKS API must use valid, restricted CIDR ranges."
  }
}
