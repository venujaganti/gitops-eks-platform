
# Phase 2 foundation only.
# AWS infrastructure modules will be connected in later phases.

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
